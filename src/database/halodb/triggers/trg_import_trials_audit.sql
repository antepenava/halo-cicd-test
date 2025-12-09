create or replace editionable trigger halodb.trg_import_trials_audit after
    insert or update or delete on halodb.import_trials
    for each row
declare
    audit_seq_num number := halo.gom_audit_tables_seq.nextval;
begin
    if inserting
    or updating then  
    -- Old value  
        insert into import_trials_temp_audit (
            audit_user,
            audit_timestamp,
            audit_seq,
            old_new,
            trial_number,
            product,
            global_allergen,
            objective,
            phase,
            trial_type,
            sponsor,
            countries,
            status,
            ictr,
            lplv
        ) values  
    -- OBS: ID inserted as NEW ######  
         ( v('APP_USER'),
                   current_timestamp,
                   audit_seq_num,
                   'OLD',
                   :new.trial_number,
                   :old.product,
                   :old.global_allergen,
                   :old.objective,
                   :old.phase,
                   :old.trial_type,
                   :old.sponsor,
                   :old.countries,
                   :old.status,
                   :old.ictr,
                   :old.lplv );  
    -- New values  
        insert into import_trials_temp_audit (
            audit_user,
            audit_timestamp,
            audit_seq,
            old_new,
            trial_number,
            product,
            global_allergen,
            objective,
            phase,
            trial_type,
            sponsor,
            countries,
            status,
            ictr,
            lplv
        ) values ( v('APP_USER'),
                   current_timestamp,
                   audit_seq_num,
                   'NEW',
                   :new.trial_number,
                   :new.product,
                   :new.global_allergen,
                   :new.objective,
                   :new.phase,
                   :new.trial_type,
                   :new.sponsor,
                   :new.countries,
                   :new.status,
                   :new.ictr,
                   :new.lplv );

    elsif deleting then  
    -- Old value  
        insert into import_trials_temp_audit (
            audit_user,
            audit_timestamp,
            audit_seq,
            old_new,
            trial_number,
            product,
            global_allergen,
            objective,
            phase,
            trial_type,
            sponsor,
            countries,
            status,
            ictr,
            lplv
        ) values ( v('APP_USER'),
                   current_timestamp,
                   audit_seq_num,
                   'OLD',
                   :old.trial_number,
                   :old.product,
                   :old.global_allergen,
                   :old.objective,
                   :old.phase,
                   :old.trial_type,
                   :old.sponsor,
                   :old.countries,
                   :old.status,
                   :new.ictr,
                   :new.lplv );

    end if;
end;
/

alter trigger halodb.trg_import_trials_audit enable;


-- sqlcl_snapshot {"hash":"e7d5e11906d577c5bb0321acea9476bdea58173d","type":"TRIGGER","name":"TRG_IMPORT_TRIALS_AUDIT","schemaName":"HALODB","sxml":""}