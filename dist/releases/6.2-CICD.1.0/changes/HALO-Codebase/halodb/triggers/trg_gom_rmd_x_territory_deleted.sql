-- liquibase formatted sql
-- changeset HALODB:1764329815226 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_rmd_x_territory_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_rmd_x_territory_deleted.sql:null:bdf5a829cc24bdb225a59fb7b7ec3bb6ca707769:create

create or replace editionable trigger halodb.trg_gom_rmd_x_territory_deleted before
    delete on halodb.gom_rmd_x_territory
    for each row
begin
    insert into gom_rmd_x_territory_delete_log (
        pk,
        gom_rmd_x_territory_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_rmd_x_territory_delete_log_pk.nextval,
               :old.rxt_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_rmd_x_territory_deleted enable;

