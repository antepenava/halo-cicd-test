-- liquibase formatted sql
-- changeset HALODB:1764329875497 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_st_admin_route_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_st_admin_route_deleted.sql:null:9d5dafa2d5b4a87b2f1019625e707b6ca00937db:create

create or replace editionable trigger halodb.trg_mpd_st_admin_route_deleted before
    delete on halodb.mpd_st_admin_route
    for each row
begin
    insert into mpd_st_admin_route_delete_log (
        pk,
        mpd_st_admin_route_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mpd_st_admin_route_delete_log_pk.nextval,
               :old.mpd_st_admin_route_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mpd_st_admin_route_deleted enable;

