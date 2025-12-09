-- liquibase formatted sql
-- changeset HALODB:1764329746668 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_dev_si_period_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_dev_si_period_deleted.sql:null:0593ae4f65e82d08f873ea6cfcf106a2cbf9385e:create

create or replace editionable trigger halodb.trg_gom_dev_si_period_deleted before
    delete on halodb.gom_dev_si_period
    for each row
begin
    insert into gom_dev_si_period_delete_log (
        pk,
        gom_dev_si_period_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_gom_dev_si_period_delete_log_pk.nextval,
               :old.gom_dev_si_period_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_gom_dev_si_period_deleted enable;

