-- liquibase formatted sql
-- changeset HALO:1764324608940 stripComments:false  logicalFilePath:HALO-Codebase\halo\functions\gom_s3_presigned_url.sql
-- sqlcl_snapshot src/database/halo/functions/gom_s3_presigned_url.sql:null:3e5ea055b9d26fdd981464dc56277f617d36958a:create

create or replace function halo.gom_s3_presigned_url (
    p_object       varchar2,
    p_strip_quotes number default 0,
    p_type         varchar2 default 'GET',
    p_bucket       varchar2 default null
) return clob is 
------------------------------------------------ 
-- Purpose:            Returns an S3 object url (this allows direct download of the object - the URL contains the required signatures to access the object in S3) 
-- Input/Output:       p_object: S3 object name (name of the object to download) 
--                     Returns: The URL to download the object directly (without authorization) 
-- Version:            1.0, 11-01-2020 PSP, Created  [HALO Patch 2.1.1 / CSSERVICE-21896] 
--                     2.0, 22-07-2020 PSP, Updated to use the /geturl part of the API, HALO 2.2.6 
--                     3.0, 03-SEP-2020 PSP, Added support for specific bucket, HALO 2.3 
--                     4.0, 31-08-2021, PSP Optimized in relation to JIRA HAL-37 
------------------------------------------------ 
    l_url          varchar2(4000);
    l_responsebody clob;
    l_requestbody  varchar2(32767);
    l_err          varchar2(32000);
    l_bucket       varchar2(1000);
begin
    l_url := gom_get_common_profile_value('S3 Integration', 'S3_URL_API')
             || '/geturl';
    l_bucket := p_bucket; 
    
   -- Use default bucket if nothing else is provided 
    if l_bucket is null then
        l_bucket := gom_get_common_profile_value('S3 Integration', 'S3_BUCKETNAME');
    end if;
    select
        json_object(
            's3_bucket' value l_bucket,
                    's3_object' value(p_object),
                    's3_method' value decode(p_type, 'POST', 'putObject', 'getObject')
        )
    into l_requestbody
    from
        dual;

    dbms_lob.createtemporary(l_responsebody, false);
    apex_web_service.g_request_headers.delete();
    apex_web_service.g_request_headers(1).name := 'content-type';
    apex_web_service.g_request_headers(1).value := 'application/json; charset=UTF-8';
    l_responsebody := apex_web_service.make_rest_request(
        p_url         => l_url,
        p_body        => l_requestbody,
        p_http_method => 'POST'
    );

    if p_strip_quotes = 1 then
        select
            trim(both '"' from l_responsebody)
        into l_responsebody
        from
            dual;

    end if;

    return l_responsebody;
exception
    when others then
        select
            utl_http.get_detailed_sqlerrm
        into l_err
        from
            dual;

        return l_err;
end gom_s3_presigned_url;
/

