create or replace editionable trigger halodb.trg_gom_process_master_x_product_audit after
    insert or update or delete on halodb.gom_process_master_x_product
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
        master_id = :old.gxp_master_id;

    if (
        inserting
        and l_revision_only = 0
    )
    or updating then
    -- Old value  
        insert into gom_process_master_x_product_temp_audit (
            audit_user,
            audit_timestamp,
            audit_seq,
            old_new,
            mah,
            databaseholder,
            joint_escalation,
            ccsi_in_place,
            countries,
            gxp_master_id,
            gxp_product_id,
            gxp_revision,
            product_type,
            blinding_status,
            study_arm
        ) values  
    -- OBS: ID inserted as NEW ######  
         ( v('APP_USER'),
                   current_timestamp,
                   audit_seq_num,
                   'OLD',
                   :old.mah,
                   :old.databaseholder,
                   :old.joint_escalation,
                   :old.ccsi_in_place,
                   :old.countries,
                   :new.gxp_master_id,
                   :old.gxp_product_id,
                   :old.gxp_revision,
                   :old.product_type,
                   :old.blinding_status,
                   :old.study_arm );  
    -- New values  
        insert into gom_process_master_x_product_temp_audit (
            audit_user,
            audit_timestamp,
            audit_seq,
            old_new,
            mah,
            databaseholder,
            joint_escalation,
            ccsi_in_place,
            countries,
            gxp_master_id,
            gxp_product_id,
            gxp_revision,
            product_type,
            blinding_status,
            study_arm
        ) values ( v('APP_USER'),
                   current_timestamp,
                   audit_seq_num,
                   'NEW',
                   :new.mah,
                   :new.databaseholder,
                   :new.joint_escalation,
                   :new.ccsi_in_place,
                   :new.countries,
                   :new.gxp_master_id,
                   :new.gxp_product_id,
                   :new.gxp_revision,
                   :new.product_type,
                   :new.blinding_status,
                   :new.study_arm );

    elsif deleting then  
    -- Old value  
        insert into gom_process_master_x_product_temp_audit (
            audit_user,
            audit_timestamp,
            audit_seq,
            old_new,
            mah,
            databaseholder,
            joint_escalation,
            ccsi_in_place,
            countries,
            gxp_master_id,
            gxp_product_id,
            gxp_revision,
            product_type,
            blinding_status,
            study_arm
        ) values ( v('APP_USER'),
                   current_timestamp,
                   audit_seq_num,
                   'OLD',
                   :old.mah,
                   :old.databaseholder,
                   :old.joint_escalation,
                   :old.ccsi_in_place,
                   :old.countries,
                   :old.gxp_master_id,
                   :old.gxp_product_id,
                   :old.gxp_revision,
                   :old.product_type,
                   :old.blinding_status,
                   :old.study_arm );

    end if;

end;
/

alter trigger halodb.trg_gom_process_master_x_product_audit enable;


-- sqlcl_snapshot {"hash":"6d14c96907b8799f5cfca36e9a2cf8faefbce453","type":"TRIGGER","name":"TRG_GOM_PROCESS_MASTER_X_PRODUCT_AUDIT","schemaName":"HALODB","sxml":""}