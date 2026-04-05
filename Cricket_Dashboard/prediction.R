library(dplyr)
library(caret)
library(randomForest)

`%||%` <- function(a, b) if (!is.null(a) && !is.na(a)) a else b

calculate_win_probability <- function(team1, team2, format, venue,
                                      toss_winner, toss_decision, pitch_type) {
  base_prob <- 0.5
  team_ratings <- c(
    "India"=95,"Australia"=92,"England"=88,
    "New Zealand"=85,"Pakistan"=84,"South Africa"=83,
    "Sri Lanka"=78,"Bangladesh"=72,"West Indies"=76,"Afghanistan"=70
  )
  t1_rat <- ifelse(!is.na(team_ratings[team1]), team_ratings[team1], 75)
  t2_rat <- ifelse(!is.na(team_ratings[team2]), team_ratings[team2], 75)
  strength_adj <- (t1_rat - t2_rat) / 200
  toss_adj <- if(toss_winner==team1) ifelse(toss_decision=="bat",0.03,0.02) else ifelse(toss_decision=="bat",-0.03,-0.02)
  pitch_adj <- switch(pitch_type,"Flat"=0.02,"Green"=-0.03,"Dusty"=0.01,"Bouncy"=-0.02,"Spin-friendly"=0.03,0)
  venue_boost <- 0
  home_venues <- list("India"=c("Wankhede","Eden Gardens"),"Australia"=c("MCG","SCG"),
                      "England"=c("Lord's","Oval","Headingley"),"Pakistan"=c("Gaddafi"),
                      "South Africa"=c("Newlands","SuperSport Park"))
  for(nm in names(home_venues)){
    if(venue %in% home_venues[[nm]]){
      if(nm==team1) venue_boost <- 0.05
      if(nm==team2) venue_boost <- -0.05
    }
  }
  prob_team1 <- min(0.95,max(0.05,base_prob+strength_adj+toss_adj+pitch_adj+venue_boost+rnorm(1,0,0.02)))
  list(team1_prob=round(prob_team1*100,1),team2_prob=round((1-prob_team1)*100,1),
       factors=list(strength=round(strength_adj*100,1),toss=round(toss_adj*100,1),
                    pitch=round(pitch_adj*100,1),venue=round(venue_boost*100,1)))
}

get_top_performers <- function(batsmen, bowlers, format="ODI", n=10) {
  avg_col <- paste0("Average_",format); sr_col <- paste0("SR_",format)
  wkt_col <- paste0("Wickets_",format); eco_col <- paste0("Economy_",format)
  top_bat <- batsmen %>% filter(!is.na(.data[[avg_col]]),.data[[avg_col]]>0) %>%
    mutate(Score=(.data[[avg_col]]*.data[[sr_col]])/100) %>%
    arrange(desc(Score)) %>% head(n) %>%
    select(Player,Country,Score,Average=!!sym(avg_col),SR=!!sym(sr_col))
  top_bowl <- bowlers %>% filter(!is.na(.data[[eco_col]]),.data[[wkt_col]]>0) %>%
    mutate(Score=.data[[wkt_col]]/.data[[eco_col]]) %>%
    arrange(desc(Score)) %>% head(n) %>%
    select(Player,Country,Score,Wickets=!!sym(wkt_col),Economy=!!sym(eco_col))
  list(batsmen=top_bat,bowlers=top_bowl)
}