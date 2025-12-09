create or replace editionable trigger halodb.trg_adr_reaction_field_deleted before
    delete on halodb.adr_reaction_field
    for each row
begin
    insert into adr_reaction_field_delete_log (
        pk,
        adr_reaction_field_id,
        deleted_rowid,
        deleted_by,
        session_id,
        deleted_timestamp
    ) values ( halo.seq_adr_reaction_field_delete_log_pk.nextval,
               :old.adr_reaction_field_id,
               :old.rowid,
               v('APP_USER'),
               dbms_session.unique_session_id,
               current_timestamp );

end;
/

alter trigger halodb.trg_adr_reaction_field_deleted enable;


-- sqlcl_snapshot {"hash":"36b35df00408f06f6e752d18bd7cb5082c35dc24","type":"TRIGGER","name":"TRG_ADR_REACTION_FIELD_DELETED","schemaName":"HALODB","sxml":""}