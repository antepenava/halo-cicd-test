create or replace editionable trigger halodb.trg_import_qmsdocs_audit after
    insert or update or delete on halodb.import_qmsdocs
    for each row
declare
    audit_seq_num number := halo.gom_audit_tables_seq.nextval;
begin
    if inserting
    or updating then  
    -- Old value  
        insert into import_qmsdocs_temp_audit (
            audit_user,
            audit_timestamp,
            audit_seq,
            old_new,
            training_id,
            name,
            version,
            process,
            valid_from,
            owner
        ) values  
    -- OBS: ID inserted as NEW ######  
         ( v('APP_USER'),
                   current_timestamp,
                   audit_seq_num,
                   'OLD',
                   :new.training_id,
                   :old.name,
                   :old.version,
                   :old.process,
                   :old.valid_from,
                   :old.owner );  
    -- New values  
        insert into import_qmsdocs_temp_audit (
            audit_user,
            audit_timestamp,
            audit_seq,
            old_new,
            training_id,
            name,
            version,
            process,
            valid_from,
            owner
        ) values ( v('APP_USER'),
                   current_timestamp,
                   audit_seq_num,
                   'NEW',
                   :new.training_id,
                   :new.name,
                   :new.version,
                   :new.process,
                   :new.valid_from,
                   :new.owner );

    elsif deleting then  
    -- Old value  
        insert into import_qmsdocs_temp_audit (
            audit_user,
            audit_timestamp,
            audit_seq,
            old_new,
            training_id,
            name,
            version,
            process,
            valid_from,
            owner
        ) values ( v('APP_USER'),
                   current_timestamp,
                   audit_seq_num,
                   'OLD',
                   :old.training_id,
                   :old.name,
                   :old.version,
                   :old.process,
                   :old.valid_from,
                   :old.owner );

    end if;
end;
/

alter trigger halodb.trg_import_qmsdocs_audit enable;


-- sqlcl_snapshot {"hash":"2e8f1e8c4feae37639274f7d8a1731d4534bb409","type":"TRIGGER","name":"TRG_IMPORT_QMSDOCS_AUDIT","schemaName":"HALODB","sxml":""}