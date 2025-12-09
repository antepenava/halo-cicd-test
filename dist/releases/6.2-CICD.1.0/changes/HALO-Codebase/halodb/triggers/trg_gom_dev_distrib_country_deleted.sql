-- liquibase formatted sql
-- changeset HALODB:1764329743746 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_dev_distrib_country_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_dev_distrib_country_deleted.sql:null:01c56b38bce57db96e3cd9e41792ef86f40e6060:create

create or replace editionable trigger halodb.trg_gom_dev_distrib_country_deleted before
    delete on halodb.gom_dev_distrib_country
    for each row
begin
    insert into gom_dev_distrib_country_delete_log (
        pk,
        gom_dev_distrib_country_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_dev_distrib_country_delete_log_pk.nextval,
               :old.gom_dev_distrib_country_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_dev_distrib_country_deleted enable;

