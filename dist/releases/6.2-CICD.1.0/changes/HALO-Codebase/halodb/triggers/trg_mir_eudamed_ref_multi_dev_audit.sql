-- liquibase formatted sql
-- changeset HALODB:1764329845296 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_eudamed_ref_multi_dev_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_eudamed_ref_multi_dev_audit.sql:null:c6ed260b50c62c8ccd14df22ee538dc2cd004bbb:create

create or replace editionable trigger halodb.trg_mir_eudamed_ref_multi_dev_audit after
    insert or update or delete on halodb.mir_eudamed_ref_multi_dev
    for each row
declare
    record_version   number;
    decode_value     varchar2(4000 char);
    decode_value_old varchar2(4000 char);
    decode_label     apex_application_page_items.label%type;
    v_master_id      number;
    l_revision_only  number;
begin
    if v('APP_USER') is not null then -- For ICSR, bypass audit if the update is not made by an end user (i.e. updated via interface)
        select
            master_id
        into v_master_id
        from
            mir_admin_info
        where
                mir_admin_info_id = nvl(:new.mir_admin_info_id,
                                        :old.mir_admin_info_id)
            and rownum = 1
        order by
            revision desc;

        select
            count(1)
        into l_revision_only
        from
            halo_audit_rev_only
        where
            master_id = v_master_id;

        if (
            inserting
            and ( l_revision_only = 0 )
        )
        or updating then
            record_version := halo.gom_current_record_version(v_master_id) + 1;
            if nvl(:old.mir_admin_info_id,
                   '-1') <> nvl(:new.mir_admin_info_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_ADMIN_INFO_ID',
                    p_page_id          => 241,
                    p_value            => :new.mir_admin_info_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_admin_info_id,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    v_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.eudamed_ref_multi_dev_value,
                   '-1') <> nvl(:new.eudamed_ref_multi_dev_value,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'EUDAMED_REF_MULTI_DEV_VALUE',
                    p_page_id          => 241,
                    p_value            => :new.eudamed_ref_multi_dev_value,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.eudamed_ref_multi_dev_value,
                    p_interactive_grid => 0,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    v_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

        elsif deleting then
            record_version := halo.gom_current_record_version(v_master_id) + 1;
            if :old.mir_admin_info_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_ADMIN_INFO_ID',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_admin_info_id,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    v_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.eudamed_ref_multi_dev_value is not null then
                halo.get_audit_values(
                    p_source_name      => 'EUDAMED_REF_MULTI_DEV_VALUE',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.eudamed_ref_multi_dev_value,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    v_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

        end if;

    end if;
end;
/

alter trigger halodb.trg_mir_eudamed_ref_multi_dev_audit enable;

