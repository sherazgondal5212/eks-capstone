FROM public.ecr.aws/docker/library/python:3.13-alpine
RUN apk upgrade --no-cache && python -m pip uninstall -y pip
WORKDIR /app
COPY app.py .
USER 10001:10001
EXPOSE 8080
CMD ["python", "app.py"]
