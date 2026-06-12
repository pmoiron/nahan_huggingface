FROM node:18

WORKDIR /app

# نصب ابزارهای مورد نیاز برای اجرای بدون خطای هسته کلودفلر
RUN apt-get update && apt-get install -y libc6

# نصب ابزار رنگلر
RUN npm init -y && npm install wrangler@3

# کپی کردن کد اصلی ورکر نهان
COPY _worker.js .

# ساخت فایل تنظیمات رنگلر با نام دقیق متغیر IOT_DB طبق راهنمای گیت‌هاب
RUN echo 'name = "nahan-core"\nmain = "_worker.js"\ncompatibility_date = "2024-01-01"\n\n[[d1_databases]]\nbinding = "IOT_DB"\ndatabase_name = "iot_db"\ndatabase_id = "local_db"' > wrangler.toml

EXPOSE 7860

# اجرای پنل روی پورت هاگینگ فیس همراه با دیتابیس لوکال SQLite
CMD ["npx", "wrangler", "dev", "--port", "7860", "--ip", "0.0.0.0", "--local", "--persist-to", "./data"]
