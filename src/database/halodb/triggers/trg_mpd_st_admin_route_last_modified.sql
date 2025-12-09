create or replace editionable trigger halodb.trg_mpd_st_admin_route_last_modified before
    insert or update on halodb.mpd_st_admin_route
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_st_admin_route_last_modified enable;


-- sqlcl_snapshot {"hash":"e2be0c980a0b712af7a1343e4abebf82d4c7f0c6","type":"TRIGGER","name":"TRG_MPD_ST_ADMIN_ROUTE_LAST_MODIFIED","schemaName":"HALODB","sxml":""}