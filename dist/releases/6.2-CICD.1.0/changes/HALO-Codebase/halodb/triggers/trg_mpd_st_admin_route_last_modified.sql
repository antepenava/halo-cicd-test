-- liquibase formatted sql
-- changeset HALODB:1764329875573 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_st_admin_route_last_modified.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_st_admin_route_last_modified.sql:null:4d6aceaff2ac28d800edbf6f9c93e414d3b21460:create

create or replace editionable trigger halodb.trg_mpd_st_admin_route_last_modified before
    insert or update on halodb.mpd_st_admin_route
    for each row
begin
    :new.last_modified_date := current_timestamp;
end;
/

alter trigger halodb.trg_mpd_st_admin_route_last_modified enable;

