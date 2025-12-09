-- liquibase formatted sql
-- changeset HALODB:1764329836400 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mir_dev_nb_cert_num_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mir_dev_nb_cert_num_audit.sql:null:63d558bbef9712bd9c3cc1818fa5dc98eb8b2c0e:create

create or replace editionable trigger halodb.trg_mir_dev_nb_cert_num_audit after
    insert or update or delete on halodb.mir_dev_nb_cert_num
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
            mir_device_info
        where
                mir_device_info_id = nvl(:new.mir_device_info_id,
                                         :old.mir_device_info_id)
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
            if nvl(:old.mir_device_info_id,
                   '-1') <> nvl(:new.mir_device_info_id,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'MIR_DEVICE_INFO_ID',
                    p_page_id          => 241,
                    p_value            => :new.mir_device_info_id,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.mir_device_info_id,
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

            if nvl(:old.nb_cert_num_value,
                   '-1') <> nvl(:new.nb_cert_num_value,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'NB_CERT_NUM_VALUE',
                    p_page_id          => 241,
                    p_value            => :new.nb_cert_num_value,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.nb_cert_num_value,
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
            if :old.mir_device_info_id is not null then
                halo.get_audit_values(
                    p_source_name      => 'MIR_DEVICE_INFO_ID',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.mir_device_info_id,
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

            if :old.nb_cert_num_value is not null then
                halo.get_audit_values(
                    p_source_name      => 'NB_CERT_NUM_VALUE',
                    p_page_id          => 241,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.nb_cert_num_value,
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

alter trigger halodb.trg_mir_dev_nb_cert_num_audit enable;

