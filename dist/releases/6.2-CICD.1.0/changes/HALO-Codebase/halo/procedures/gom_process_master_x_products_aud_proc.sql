-- liquibase formatted sql
-- changeset HALO:1764246513221 stripComments:false  logicalFilePath:HALO-Codebase\halo\procedures\gom_process_master_x_products_aud_proc.sql
-- sqlcl_snapshot src/database/halo/procedures/gom_process_master_x_products_aud_proc.sql:null:10e47cc3882b3f4aedee6c92f0c22a25c88d07a1:create

create or replace procedure halo.gom_process_master_x_products_aud_proc (
    p_master_id in number default null
) is 
------------------------------------------------
-- Purpose:            Writes pending audit records to the shared audit log for the master / product cross table
-- Input/Output:       p_master_id: ID of the record to audit
-- Changes:             
--                     1.0, 2022-11-09 Created (https://insife.atlassian.net/browse/HLP-2575), PSP
--                     2.0, 2023-01-30 Added additional columns for study products to the update/insert part, https://insife.atlassian.net/browse/HLP-3252   
--                     3.0, 2024-02-21 JD, Added context filter for multi-tenancy
--                     4.0, 2024-11-28 HLP-10294 reset the deleting flag
--					   5.0, 2025-06-19 AJ, Call for APEX_ITEM.TEXT_FROM_LOV replaced with selecting the values in proc itself
------------------------------------------------ 
    old_row          gom_process_master_x_product_temp_audit%rowtype;
    new_row          gom_process_master_x_product_temp_audit%rowtype;
    deleting         number := 0;
    record_version   number;
    product          gom_process_master.master_title%type;
    decode_value     varchar2(4000 char);
    decode_value_old varchar2(4000 char);
    decode_label     apex_application_page_items.label%type;
    l_temp           varchar2(4000 char);
    cursor audit_recs is 
     -- Fetch unprocessed audit records (ordered to ensure the audit entries are processed in the correct order if multiple exist for the same record)
    select distinct
        audit_seq
    from
        gom_process_master_x_product_temp_audit
    where
        gxp_master_id = p_master_id
        or p_master_id is null
        and entity_id = sys_context('halo_ctx', 'HALO_ENTITY_ID')
    order by
        audit_seq asc;

begin
    -- Loop through each unprocessed dataset (old and new values)
    for recs in audit_recs loop
        select
            *
        into old_row
        from
            gom_process_master_x_product_temp_audit
        where
                audit_seq = recs.audit_seq
            and old_new = 'OLD';

        begin
            select
                *
            into new_row
            from
                gom_process_master_x_product_temp_audit
            where
                    audit_seq = recs.audit_seq
                and old_new = 'NEW';
         -- New record found so NOT deleting
            deleting := 0;
        exception
            when no_data_found then
                deleting := 1;
        end;

        begin
            select
                product
            into product
            from
                view_products
            where
                product_id = nvl(new_row.gxp_product_id, old_row.gxp_product_id);

        exception
            when others then
                product := null;
        end;

        if deleting = 0 then -- Updating or inserting  
            record_version := gom_current_record_version(new_row.gxp_master_id) + 1;
            if nvl(old_row.gxp_product_id, -1) <> nvl(new_row.gxp_product_id, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Linked product ['
                                                                                || product
                                                                                || ']', product, new_row.gxp_master_id,
                                   record_version);

            end if;

            if nvl(old_row.mah, -1) <> nvl(new_row.mah, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Linked product ['
                                                                                || product
                                                                                || '] - MAH', new_row.mah, new_row.gxp_master_id,
                                   record_version);
            end if;

            begin
                select distinct
                    orgentity
                into l_temp
                from
                    view_orgentities_all
                where
                    orgentity_id = new_row.databaseholder;

            exception
                when others then
                    null;
            end;

            if nvl(old_row.databaseholder, -1) <> nvl(new_row.databaseholder, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Linked product ['
                                                                                || product
                                                                                || '] - Databaseholder', l_temp, new_row.gxp_master_id
                                                                                ,
                                   record_version);
            end if;  
--             if nvl(OLD_ROW.DATABASEHOLDER, -1) <> nvl(NEW_ROW.DATABASEHOLDER, -1) then GOM_AUDIT_CHAR_ADD(new_row.audit_user, new_row.audit_timestamp, 'Linked product [' || PRODUCT || '] - Databaseholder', APEX_ITEM.TEXT_FROM_LOV(new_row.DATABASEHOLDER, 'ORGENTITIES', NULL), new_row.GXP_MASTER_ID, record_version);  end if;  
            begin
                select
                    lv_charval1
                into l_temp
                from
                    gom_lv
                where
                        lv_refid = 47
                    and lv_numval1 = new_row.joint_escalation;

            exception
                when others then
                    null;
            end;

            if nvl(old_row.joint_escalation, -1) <> nvl(new_row.joint_escalation, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Linked product ['
                                                                                || product
                                                                                || '] - Joint Escalation process', l_temp, new_row.gxp_master_id
                                                                                ,
                                   record_version);
            end if;  
--             if nvl(OLD_ROW.JOINT_ESCALATION, -1) <> nvl(NEW_ROW.JOINT_ESCALATION, -1) then GOM_AUDIT_CHAR_ADD(new_row.audit_user, new_row.audit_timestamp, 'Linked product [' || PRODUCT || '] - Joint Escalation process', APEX_ITEM.TEXT_FROM_LOV(new_row.JOINT_ESCALATION, 'JOINT_ESCALATION_PROCESS', NULL), new_row.GXP_MASTER_ID, record_version);  end if;  
            begin
                select
                    lv_charval1
                into l_temp
                from
                    gom_lv
                where
                        lv_refid = 48
                    and lv_numval1 = new_row.ccsi_in_place;

            exception
                when others then
                    null;
            end;

            if nvl(old_row.ccsi_in_place, -1) <> nvl(new_row.ccsi_in_place, -1) then
                gom_audit_char_add(new_row.audit_user, new_row.audit_timestamp, 'Linked product ['
                                                                                || product
                                                                                || '] - CCSI in place', l_temp, new_row.gxp_master_id
                                                                                ,
                                   record_version);
            end if;  
--             if nvl(OLD_ROW.CCSI_IN_PLACE, -1) <> nvl(NEW_ROW.CCSI_IN_PLACE, -1) then GOM_AUDIT_CHAR_ADD(new_row.audit_user, new_row.audit_timestamp, 'Linked product [' || PRODUCT || '] - CCSI in place', APEX_ITEM.TEXT_FROM_LOV(new_row.DATABASEHOLDER, 'CCSI_IN_PLACE', NULL), new_row.GXP_MASTER_ID, record_version);  end if;  
            if nvl(old_row.countries, -1) <> nvl(new_row.countries, -1) then
                gom_audit_char_add(new_row.audit_user,
                                   new_row.audit_timestamp,
                                   'Linked product ['
                                   || product
                                   || '] - Countries',
                                   gom_get_multi_val_lov(new_row.countries, 'TERRITORIES'),
                                   new_row.gxp_master_id,
                                   record_version);
            end if;

            if nvl(old_row.study_arm, -1) <> nvl(new_row.study_arm, -1) then
                get_audit_values(
                    p_source_name      => 'STUDY_ARM',
                    p_page_id          => 104,
                    p_value            => new_row.study_arm,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => old_row.study_arm,
                    p_interactive_grid => 1,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    'Linked product ['
                    || product
                    || '] '
                    || decode_label,
                    decode_value,
                    new_row.gxp_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(old_row.blinding_status, -1) <> nvl(new_row.blinding_status, -1) then
                get_audit_values(
                    p_source_name      => 'BLINDING_STATUS',
                    p_page_id          => 104,
                    p_value            => new_row.blinding_status,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => old_row.blinding_status,
                    p_interactive_grid => 1,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    'Linked product ['
                    || product
                    || '] '
                    || decode_label,
                    decode_value,
                    new_row.gxp_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(old_row.product_type, -1) <> nvl(new_row.product_type, -1) then
                get_audit_values(
                    p_source_name      => 'PRODUCT_TYPE',
                    p_page_id          => 104,
                    p_value            => new_row.product_type,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => old_row.product_type,
                    p_interactive_grid => 1,
                    p_decode_value_old => decode_value_old
                );

                gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    'Linked product ['
                    || product
                    || '] '
                    || decode_label,
                    decode_value,
                    new_row.gxp_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

        elsif deleting = 1 then
            record_version := gom_current_record_version(old_row.gxp_master_id) + 1;
            if old_row.gxp_product_id is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Linked product ['
                                                                                || product
                                                                                || ']', '[Deleted]', old_row.gxp_master_id,
                                   record_version);

            end if;

            if old_row.mah is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Linked product ['
                                                                                || product
                                                                                || '] - MAH', '[Deleted]', old_row.gxp_master_id,
                                   record_version);
            end if;

            if old_row.databaseholder is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Linked product ['
                                                                                || product
                                                                                || '] - Databaseholder', '[Deleted]', old_row.gxp_master_id
                                                                                ,
                                   record_version);
            end if;

            if old_row.joint_escalation is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Linked product ['
                                                                                || product
                                                                                || '] - Joint Escalation process', '[Deleted]', old_row.gxp_master_id
                                                                                ,
                                   record_version);
            end if;

            if old_row.ccsi_in_place is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Linked product ['
                                                                                || product
                                                                                || '] - CCSI in place', '[Deleted]', old_row.gxp_master_id
                                                                                ,
                                   record_version);
            end if;

            if old_row.countries is not null then
                gom_audit_char_add(old_row.audit_user, old_row.audit_timestamp, 'Linked product ['
                                                                                || product
                                                                                || '] - Countries', '[Deleted]', old_row.gxp_master_id
                                                                                ,
                                   record_version);
            end if;

        end if;
      -- Clear temp audit record after moving data into the audit log
        delete from gom_process_master_x_product_temp_audit
        where
            audit_seq = recs.audit_seq;

    end loop;
end;
/

