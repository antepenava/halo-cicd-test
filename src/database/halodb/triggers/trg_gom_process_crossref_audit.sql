create or replace editionable trigger halodb.trg_gom_process_crossref_audit after
    insert or update or delete on halodb.gom_process_crossref
    for each row
declare
    audit_seq_num   number := halo.gom_audit_tables_seq.nextval;
    l_revision_only number;
begin
    select
        count(1)
    into l_revision_only
    from
        halo_audit_rev_only
    where
        master_id = :old.master_id;

    if (
        inserting
        and l_revision_only = 0
    )
    or updating then   
    -- Old value  
        insert into gom_process_crossref_temp_audit (
            child_sequence_no,
            audit_user,
            audit_timestamp,
            audit_seq,
            old_new,
            page_id,
            master_id,
            master_revision,
            study_list,
            product_list,
            orgentity_list,
            territory_list,
            custom_1,
            custom_2,
            custom_3,
            custom_4,
            custom_5,
            crossref_id
        ) values  
    -- OBS: ID inserted as NEW ######  
         ( :old.child_sequence_no,
                   v('APP_USER'),
                   current_timestamp,
                   audit_seq_num,
                   'OLD',
                   :old.page_id,
                   :new.master_id,
                   :old.master_revision,
                   :old.study_list,
                   :old.product_list,
                   :old.orgentity_list,
                   :old.territory_list,
                   :old.custom_1,
                   :old.custom_2,
                   :old.custom_3,
                   :old.custom_4,
                   :old.custom_5,
                   :old.crossref_id );  
    -- New values  
        insert into gom_process_crossref_temp_audit (
            child_sequence_no,
            audit_user,
            audit_timestamp,
            audit_seq,
            old_new,
            page_id,
            master_id,
            master_revision,
            study_list,
            product_list,
            orgentity_list,
            territory_list,
            custom_1,
            custom_2,
            custom_3,
            custom_4,
            custom_5,
            crossref_id
        ) values ( :new.child_sequence_no,
                   v('APP_USER'),
                   current_timestamp,
                   audit_seq_num,
                   'NEW',
                   :new.page_id,
                   :new.master_id,
                   :new.master_revision,
                   :new.study_list,
                   :new.product_list,
                   :new.orgentity_list,
                   :new.territory_list,
                   :new.custom_1,
                   :new.custom_2,
                   :new.custom_3,
                   :new.custom_4,
                   :new.custom_5,
                   :new.crossref_id );

    elsif deleting then  
    -- Old value  
        insert into gom_process_crossref_temp_audit (
            child_sequence_no,
            audit_user,
            audit_timestamp,
            audit_seq,
            old_new,
            page_id,
            master_id,
            master_revision,
            study_list,
            product_list,
            orgentity_list,
            territory_list,
            custom_1,
            custom_2,
            custom_3,
            custom_4,
            custom_5,
            crossref_id
        ) values ( :old.child_sequence_no,
                   v('APP_USER'),
                   current_timestamp,
                   audit_seq_num,
                   'OLD',
                   :old.page_id,
                   :old.master_id,
                   :old.master_revision,
                   :old.study_list,
                   :old.product_list,
                   :old.orgentity_list,
                   :old.territory_list,
                   :old.custom_1,
                   :old.custom_2,
                   :old.custom_3,
                   :old.custom_4,
                   :old.custom_5,
                   :old.crossref_id );

    end if;

end;
/

alter trigger halodb.trg_gom_process_crossref_audit enable;


-- sqlcl_snapshot {"hash":"df5892e4d4f136be1b7e4070df221cc9f86d10dd","type":"TRIGGER","name":"TRG_GOM_PROCESS_CROSSREF_AUDIT","schemaName":"HALODB","sxml":""}