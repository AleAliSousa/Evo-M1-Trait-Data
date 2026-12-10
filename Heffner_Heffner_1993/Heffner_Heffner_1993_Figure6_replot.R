## Replot of Fig. 6 (localization vs angle) from the analysis CSV.
local({
  d <- read.csv("Heffner_Heffner_1993_Figure6.csv", stringsAsFactors = FALSE)
  png("Heffner_Heffner_1993_Figure6_replot.png", width = 1100, height = 1000)
  par(mfrow = c(2, 1))
  for (p in c("A", "B")) {
    s0 <- d[d$panel == p, ]
    plot(NULL, xlim = c(0, 180), ylim = c(0, 1),
         xlab = "Angle of separation (deg)", ylab = "Performance",
         main = paste("Heffner & Heffner 1993, Fig. 6", p, "-",
                      unique(s0$stimulus)))
    abline(h = 0.5, lty = 2, col = "grey50")
    mm <- tapply(s0$performance, s0$angle_deg, mean)
    lines(as.numeric(names(mm)), mm, col = "grey40")
    for (a in c("A", "B", "C", "D")) {
      s <- s0[s0$animal_id == paste("mole rat", a), ]
      text(s$angle_deg, s$performance, labels = a)
    }
  }
  dev.off()
})
