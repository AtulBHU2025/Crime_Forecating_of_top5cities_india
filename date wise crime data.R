install.packages("TSA")
install.packages("tseries")

library(TSA)
library(tseries)
install.packages("forecast")
library(forecast)

#
#Plot Box test function
#
plotBoxTest<-function(dat,df=1){
  par(mfrow=c(2,1))
  pvs=rep(1,16)
  for(i in (df+1):16)
    pvs[i]=Box.test(dat,lag=i,fitdf=df)$p.value
  plot(pvs,las=1,log="y",main="Box-Pierce");
  abline(h=10^(-(1:10)),col='grey')
  
  pvs=rep(1,16)
  for(i in (df+1):16)
    pvs[i]=Box.test(dat,lag=i,type="Ljung",fitdf=df)$p.value
  plot(pvs,las=1,log="y",main="Box-Pierce");
  abline(h=10^(-(1:10)),col='grey')
  par(mfrow=c(1,1))
}
fp=file.choose()
df=read.csv(fp)
df
summary(df)
head(df)
str(data)
head(data)
install.packages("lubridate")
library(lubridate)
df$new_date=ymd(df$date)

summary(df)
#drop date column which is string
df$date <- NULL
head(df)

names(df)[names(df) == "new_date"] <- "date"
head(df)

# Reorder by column names
df <- df[, c("date", "Total.Crimes")]
head(df)
#
#Test for stationarity

plot(df,type="l")
ts_data <- ts(df$Total.Crimes, frequency = 12)  # assuming monthly data
decomp <- stl(ts_data, s.window = "periodic")
plot(decomp)
adf.test(ts_data)  # replace ts_data with your actual ts object

adf.test(df$Total.Crimes)
pp.test(df$Total.Crimes)

#Remove linear trend
# Create a time index (1, 2, 3, ..., n)
df$time_index <- 1:nrow(df)

# Fit a linear model: crimes ~ time
linearModel <- lm(Total.Crimes ~ time_index, data = df)

summary(linearModel)

dat.res<-resid(linearModel)
plot(dat.res,type='l')
abline(h=0,col='grey')
plot(df$Total.Crimes)
abline(linearModel,col='red')

#ACF
acf(dat.res)
pacf(dat.res)

#Try some ARMA models for residuals

md10=Arima(dat.res,order=c(1,0,0))
md01=Arima(dat.res,order=c(0,0,1))
md11=Arima(dat.res,order=c(1,0,1))


summary(md10)
summary(md01)
summary(md11)

ar.res=resid(md10)
plot(ar.res,type='l')
acf(ar.res)
pacf(ar.res)

Box.test(ar.res) #Wrong
Box.test(ar.res,lag=3,fitdf = 2)
Box.test(ar.res,lag=5,fitdf = 2)

plotBoxTest(ar.res,df=2)

# Try some Seasonal Models
md1s10=Arima(
  dat.res,order = c(1,0,0),seasonal = list(
    order=c(1,0,0),period=5
  )
)
md1s01=Arima(
  dat.res,order=c(1,0,0),seasonal = list(
    order=c(0,0,1),period=5
  )
)
md1s11=Arima(
  dat.res,order=c(1,0,0),seasonal = list(
    order=c(1,0,1),period=5
  )
)
summary(md1s10)
summary(md1s01)
summary(md1s11)

sarima.res<-resid(md1s11)
plot(sarima.res,type='l')
acf(sarima.res)
pacf(sarima.res)

plotBoxTest(sarima.res,df=4)

plot(forecast(md1s10,h=100))
plot(forecast(md10,h=100))

# Or try order 12 ,because... month!

md1s10=Arima(
  dat.res,order = c(1,0,0),seasonal = list(
    order=c(1,0,0),period=12
  )
)

summary(md1s10)

sarima.res<-resid(md1s10)
plot(sarima.res,type='l')

acf(sarima.res)
pacf(sarima.res)

plotBoxTest(sarima.res)

plot(forecast(md1s10),h=100)

# Try some ARIMA models for the original data

plot(diff(df$Total.Crimes))
acf(diff(df$Total.Crimes))
pacf(diff(df$Total.Crimes))

ar(diff(df$Total.Crimes),aic = T)

md00=Arima(df$Total.Crimes,order=c(0,1,0))
md10=Arima(df$Total.Crimes,order=c(1,1,0))
md11=Arima(df$Total.Crimes,order=c(1,1,1))

summary(md00)
summary(md10)
summary(md11)

arima.res<-resid(md10)
plot(arima.res)
acf(arima.res)
pacf(arima.res)
plotBoxTest(arima.res,df=1)

md1s10=Arima(df$Total.Crimes,order = c(1,1,0),seasonal = list(
  order=c(1,0,0),period=5
))
md1s01=Arima(df$Total.Crimes,order = c(1,1,0),seasonal = list(
  order=c(0,0,1),period=5
))
md1s11=Arima(df$Total.Crimes,order = c(1,1,0),seasonal = list(
  order=c(1,0,1),period=5
))

summary(md1s10)
summary(md1s01)
summary(md1s11)

plot(forecast(md1s11,h=50)) #Is this what we want?

sarima.res=resid(md1s11)



plot(sarima.res)
acf(sarima.res)
pacf(sarima.res)

plotBoxTest(sarima.res,df=3)

#Auto Arima
md.auto=auto.arima(df$Total.Crimes)
summary(md.auto)
plot(forecast(md.auto,h=50)) #this looks better



auto.res=resid(md.auto)
plot(auto.res)
acf(auto.res)
pacf(auto.res)

plotBoxTest(auto.res,df=1)

# A few not as good models

md5=Arima(df$Total.Crimes,order=c(0,1,0),seasonal=list(
  order=c(1,0,0),period=5
))
summary(md5)
plot(forecast(md5,h=50))

md12=Arima(df$Total.Crimes,order=c(1,1,0),seasonal=list(
  order=c(1,0,0),period=12
))
summary(md12)

plot(forecast(md12,h=50))

# ARIMA with drift

md.WD=Arima(df$Total.Crimes,include.drift = T,order = c(1,0,0),seasonal=list(
  order=c(1,0,0),period=5
))
summary(md.WD)
plot(forecast(md.WD,h=50))
#This also looks better,but period=12
# is still better by AIC,BIC RMSE,etc

wd.res=resid(md.WD)
plot(wd.res)
acf(wd.res)
pacf(wd.res)

#Let's look at this again
summary(linearModel)


?data
?prescrip
