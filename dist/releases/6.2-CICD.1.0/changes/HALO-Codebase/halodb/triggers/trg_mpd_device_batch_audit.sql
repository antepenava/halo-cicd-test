-- liquibase formatted sql
-- changeset HALODB:1764329861601 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_device_batch_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_device_batch_audit.sql:null:26e627cb6c757c76c2475de5fd3bb43c71187e6a:create

create or replace editionable trigger halodb.trg_mpd_device_batch_audit after
    insert or update or delete on halodb.mpd_device_batch
    for each row
declare
    record_version       number;
    decode_value         varchar2(4000 char);
    decode_value_old     varchar2(4000 char);
    decode_label         apex_application_page_items.label%type;
    parent_master_id     number;
    parent_revision      number;
    parent_revision_only number;
    l_revision_only      number;
begin
    if v('APP_USER') is not null then -- For ICSR, bypass audit if the update is not made by an end user (i.e. updated via interface)  
        select
            master_id,
            revision
        into
            parent_master_id,
            parent_revision
        from
            mpd_device md
        where
            md.mpd_device_id = nvl(:new.mpd_device_id,
                                   :old.mpd_device_id);

        select
            count(1)
        into l_revision_only
        from
            halo_audit_rev_only
        where
            master_id = parent_master_id;

        if (
            inserting
            and ( l_revision_only = 0 )
        )
        or updating then
            record_version := halo.gom_current_record_version(parent_master_id) + 1;
            if nvl(:old.batch_num,
                   '-1') <> nvl(:new.batch_num,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'BATCH_NUM',
                    p_page_id          => 256,
                    p_value            => :new.batch_num,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.batch_num,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    parent_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.expiration_date,
                   to_timestamp('19000101',
                   'YYYYMMDD')) <> nvl(:new.expiration_date,
                                       to_timestamp('19000101',
                                       'YYYYMMDD')) then
                halo.get_audit_values(
                    p_source_name      => 'EXPIRATION_DATE',
                    p_page_id          => 256,
                    p_value            => :new.expiration_date,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.expiration_date,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    parent_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if nvl(:old.sender_local_code,
                   '-1') <> nvl(:new.sender_local_code,
                                '-1') then
                halo.get_audit_values(
                    p_source_name      => 'SENDER_LOCAL_CODE',
                    p_page_id          => 256,
                    p_value            => :new.sender_local_code,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_value_old        => :old.sender_local_code,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    decode_value,
                    parent_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

        elsif deleting then
            record_version := halo.gom_current_record_version(parent_master_id) + 1;
            if :old.batch_num is not null then
                halo.get_audit_values(
                    p_source_name      => 'BATCH_NUM',
                    p_page_id          => 256,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.batch_num,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    parent_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.expiration_date is not null then
                halo.get_audit_values(
                    p_source_name      => 'EXPIRATION_DATE',
                    p_page_id          => 256,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.expiration_date,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    parent_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

            if :old.sender_local_code is not null then
                halo.get_audit_values(
                    p_source_name      => 'SENDER_LOCAL_CODE',
                    p_page_id          => 256,
                    p_value            => null,
                    p_decode_value     => decode_value,
                    p_label            => decode_label,
                    p_interactive_grid => 0,
                    p_value_old        => :old.sender_local_code,
                    p_decode_value_old => decode_value_old
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    decode_label,
                    '[Deleted]',
                    parent_master_id,
                    record_version,
                    decode_value_old
                );

            end if;

        end if;

    end if;
end;
/

alter trigger halodb.trg_mpd_device_batch_audit enable;

