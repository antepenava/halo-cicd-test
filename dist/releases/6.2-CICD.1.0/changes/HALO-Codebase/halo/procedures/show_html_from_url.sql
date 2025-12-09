-- liquibase formatted sql
-- changeset HALO:1764246562655 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\show_html_from_url.sql
-- sqlcl_snapshot src/database/halo/procedures/show_html_from_url.sql:null:faf1c150974f5c5e49e574d6d73c6b18f3dc7e7f:create

create or replace procedure halo.show_html_from_url (
    p_url      in varchar2,
    p_username in varchar2 default null,
    p_password in varchar2 default null
) as 
  ------------------------------------------------ 
  -- FOR DEVELOPMENT ONLY 
  ------------------------------------------------ 
  -- Purpose:            This is a supporting procedure used to test webservice calls (or any other http call).  
  --                     Currently not used in the application 
  -- Input/Output:       p_url: Webservice URL                     
  --                     p_username: username (required if the webservice requries authentication) 
  --                     p_password: password (required if the webservice requires authentication) 
  -- Version:            2.0 
  -- Changes:            1.0, 2018-02-03 Created (PSP) 
  --                     2.0 (PSP) 2019-08-01 Added http request closure  
  ------------------------------------------------ 
    l_http_request  utl_http.req;
    l_http_response utl_http.resp;
    l_text          varchar2(32767);
begin 
  -- Make a HTTP request and get the response. 
    l_http_request := utl_http.begin_request(p_url); 
  -- Use basic authentication if required. 
    if
        p_username is not null
        and p_password is not null
    then
        utl_http.set_authentication(l_http_request, p_username, p_password);
    end if;

    l_http_response := utl_http.get_response(l_http_request); 
  -- Loop through the response. 
    begin
        loop
            utl_http.read_text(l_http_response, l_text, 32766);
            dbms_output.put_line(l_text);
        end loop;
    exception
        when utl_http.end_of_body then
            utl_http.end_response(l_http_response);
            utl_http.end_request(l_http_request);
    end;

exception
    when others then
        utl_http.end_response(l_http_response);
        utl_http.end_request(l_http_request);
        raise;
end show_html_from_url;
/

