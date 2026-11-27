ARG REGISTRY_NAME
FROM ${REGISTRY_NAME}/taskapi:v0.9.0 AS payload
FROM ${REGISTRY_NAME}/baseimages/lp1-aspnet:10.0
WORKDIR /app
COPY --from=payload /app/ ./
ENV ASPNETCORE_URLS=http://+:8080
EXPOSE 8080
ENTRYPOINT ["dotnet", "TaskApi.Api.dll"]
