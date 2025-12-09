-- liquibase formatted sql
-- changeset HALODB:1764329828818 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_import_qmsdocs_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_import_qmsdocs_audit.sql:null:488187746c6a5decdbaea5cb6c0620c6fb8e59b2:create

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

