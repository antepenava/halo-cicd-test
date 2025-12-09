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


-- sqlcl_snapshot {"hash":"0e59c8924104a13cbf74478e6d5d65dc8e8a292f","type":"TRIGGER","name":"TRG_MPD_ST_ADMIN_ROUTE_DELETED","schemaName":"HALODB","sxml":""}