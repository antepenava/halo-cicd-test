-- liquibase formatted sql
-- changeset HALODB:1764329857813 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_sae_deleted.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_sae_deleted.sql:null:4119290be5fd46bf19bb0819d0928e515c36ab43:create

create or replace editionable trigger halodb.trg_mir_sae_deleted before
    delete on halodb.mir_sae
    for each row
begin
    insert into mir_sae_delete_log (
        pk,
        mir_sae_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_mir_sae_delete_log_pk.nextval,
               :old.mir_sae_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_mir_sae_deleted enable;

