-- liquibase formatted sql
-- changeset HALODB:1764329809122 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_process_child_list_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_process_child_list_audit.sql:null:8139e0a0f6c6308aedaae099fad7e30fd0d2006f:create

create or replace editionable trigger halodb.trg_gom_process_child_list_audit after
    insert or update or delete on halodb.gom_process_child_list
    for each row
declare
    record_version   number;
    l_revision_only  number;
    l_child_label    varchar2(1000 char);
    decode_value     varchar2(4000 char);
    decode_value_old varchar2(4000 char);
    decode_label     apex_application_page_items.label%type;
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
        record_version := halo.gom_current_record_version(:new.master_id) + 1;
        if :new.child_list_id is not null then
            l_child_label := '[Child List ID: '
                             || :new.child_list_id
                             || '] ';
        end if;  

    ------------------------------------ 

        if nvl(:old.child_char255_1,
               -1) <> nvl(:new.child_char255_1,
                          -1) then
            halo.get_audit_values(
                p_source_name      => 'CHILD_CHAR255_1',
                p_page_id          => regexp_substr(:new.page_id,
                                           '([0-9]+)'),
                p_value            => :new.child_char255_1,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 1,
                p_value_old        => :old.child_char255_1,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                l_child_label || decode_label,
                decode_value,
                :new.master_id,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.child_char255_2,
               -1) <> nvl(:new.child_char255_2,
                          -1) then
            halo.get_audit_values(
                p_source_name      => 'CHILD_CHAR255_2',
                p_page_id          => regexp_substr(:new.page_id,
                                           '([0-9]+)'),
                p_value            => :new.child_char255_2,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 1,
                p_value_old        => :old.child_char255_2,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                l_child_label || decode_label,
                decode_value,
                :new.master_id,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.child_char255_3,
               -1) <> nvl(:new.child_char255_3,
                          -1) then
            halo.get_audit_values(
                p_source_name      => 'CHILD_CHAR255_3',
                p_page_id          => regexp_substr(:new.page_id,
                                           '([0-9]+)'),
                p_value            => :new.child_char255_3,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 1,
                p_value_old        => :old.child_char255_3,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                l_child_label || decode_label,
                decode_value,
                :new.master_id,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.child_char255_4,
               -1) <> nvl(:new.child_char255_4,
                          -1) then
            halo.get_audit_values(
                p_source_name      => 'CHILD_CHAR255_4',
                p_page_id          => regexp_substr(:new.page_id,
                                           '([0-9]+)'),
                p_value            => :new.child_char255_4,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 1,
                p_value_old        => :old.child_char255_4,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                l_child_label || decode_label,
                decode_value,
                :new.master_id,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.child_char4000_1,
               -1) <> nvl(:new.child_char4000_1,
                          -1) then
            halo.get_audit_values(
                p_source_name      => 'CHILD_CHAR4000_1',
                p_page_id          => regexp_substr(:new.page_id,
                                           '([0-9]+)'),
                p_value            => :new.child_char4000_1,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 1,
                p_value_old        => :old.child_char4000_1,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                l_child_label || decode_label,
                decode_value,
                :new.master_id,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.child_char4000_2,
               -1) <> nvl(:new.child_char4000_2,
                          -1) then
            halo.get_audit_values(
                p_source_name      => 'CHILD_CHAR4000_2',
                p_page_id          => regexp_substr(:new.page_id,
                                           '([0-9]+)'),
                p_value            => :new.child_char4000_2,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 1,
                p_value_old        => :old.child_char4000_2,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                l_child_label || decode_label,
                decode_value,
                :new.master_id,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.child_num_1,
               -1) <> nvl(:new.child_num_1,
                          -1) then
            halo.get_audit_values(
                p_source_name      => 'CHILD_NUM_1',
                p_page_id          => regexp_substr(:new.page_id,
                                           '([0-9]+)'),
                p_value            => :new.child_num_1,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 1,
                p_value_old        => :old.child_num_1,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                l_child_label || decode_label,
                decode_value,
                :new.master_id,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.child_num_2,
               -1) <> nvl(:new.child_num_2,
                          -1) then
            halo.get_audit_values(
                p_source_name      => 'CHILD_NUM_2',
                p_page_id          => regexp_substr(:new.page_id,
                                           '([0-9]+)'),
                p_value            => :new.child_num_2,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 1,
                p_value_old        => :old.child_num_2,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                l_child_label || decode_label,
                decode_value,
                :new.master_id,
                record_version,
                decode_value_old
            );

        end if;

        if nvl(:old.child_date_1,
               to_date('01-jan-1900',
               'dd-mon-yyyy')) <> nvl(:new.child_date_1,
                                      to_date('01-jan-1900',
                                      'dd-mon-yyyy')) then
            halo.get_audit_label(
                p_source_name      => 'CHILD_DATE_1',
                p_page_id          => regexp_substr(:new.page_id,
                                           '([0-9]+)'),
                p_label            => decode_label,
                p_interactive_grid => 1
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                l_child_label || decode_label,
                to_char(:new.child_date_1,
                        'dd-mon-yyyy'),
                :new.master_id,
                record_version,
                to_char(:old.child_date_1,
                        'dd-mon-yyyy')
            );

        end if;

        if nvl(:old.child_date_2,
               to_date('01-jan-1900',
               'dd-mon-yyyy')) <> nvl(:new.child_date_2,
                                      to_date('01-jan-1900',
                                      'dd-mon-yyyy')) then
            halo.get_audit_label(
                p_source_name      => 'CHILD_DATE_2',
                p_page_id          => regexp_substr(:new.page_id,
                                           '([0-9]+)'),
                p_label            => decode_label,
                p_interactive_grid => 1
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                l_child_label || decode_label,
                to_char(:new.child_date_2,
                        'dd-mon-yyyy'),
                :new.master_id,
                record_version,
                to_char(:old.child_date_2,
                        'dd-mon-yyyy')
            );

        end if;

        if nvl(:old.child_timestamp_1,
               to_timestamp('01-jan-1900 00:00:00',
               'dd-mon-yyyy hh24:mi:ss')) <> nvl(:new.child_timestamp_1,
                                                 to_timestamp('01-jan-1900 00:00:00',
                                                 'dd-mon-yyyy hh24:mi:ss')) then
            halo.get_audit_label(
                p_source_name      => 'CHILD_TIMESTAMP_1',
                p_page_id          => regexp_substr(:new.page_id,
                                           '([0-9]+)'),
                p_label            => decode_label,
                p_interactive_grid => 1
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                l_child_label || decode_label,
                to_char(:new.child_timestamp_1,
                        'dd-mon-yyyy'),
                :new.master_id,
                record_version,
                to_char(:old.child_timestamp_1,
                        'dd-mon-yyyy')
            );

        end if;

        if nvl(:old.child_timestamp_2,
               to_timestamp('01-jan-1900 00:00:00',
               'dd-mon-yyyy hh24:mi:ss')) <> nvl(:new.child_timestamp_2,
                                                 to_timestamp('01-jan-1900 00:00:00',
                                                 'dd-mon-yyyy hh24:mi:ss')) then
            halo.get_audit_label(
                p_source_name      => 'CHILD_TIMESTAMP_2',
                p_page_id          => regexp_substr(:new.page_id,
                                           '([0-9]+)'),
                p_label            => decode_label,
                p_interactive_grid => 1
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                l_child_label || decode_label,
                to_char(:new.child_timestamp_2,
                        'dd-mon-yyyy'),
                :new.master_id,
                record_version,
                to_char(:old.child_timestamp_2,
                        'dd-mon-yyyy')
            );

        end if;

    elsif deleting then
        record_version := halo.gom_current_record_version(:old.master_id) + 1;
        if :new.child_list_id is not null then
            l_child_label := '[Child List ID: '
                             || :old.child_list_id
                             || '] ';
        end if;

        if :old.child_char255_1 is not null then
            halo.get_audit_values(
                p_source_name      => 'CHILD_CHAR255_1',
                p_page_id          => regexp_substr(:old.page_id,
                                           '([0-9]+)'),
                p_value            => :old.child_char255_1,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 1,
                p_value_old        => :old.child_char255_1,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                l_child_label || decode_label,
                '[Deleted]',
                :old.master_id,
                record_version,
                decode_value_old
            );

        end if;

        if :old.child_char255_2 is not null then
            halo.get_audit_values(
                p_source_name      => 'CHILD_CHAR255_2',
                p_page_id          => regexp_substr(:old.page_id,
                                           '([0-9]+)'),
                p_value            => :old.child_char255_2,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 1,
                p_value_old        => :old.child_char255_2,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                l_child_label || decode_label,
                '[Deleted]',
                :old.master_id,
                record_version,
                decode_value_old
            );

        end if;

        if :old.child_char255_3 is not null then
            halo.get_audit_values(
                p_source_name      => 'CHILD_CHAR255_3',
                p_page_id          => regexp_substr(:old.page_id,
                                           '([0-9]+)'),
                p_value            => :old.child_char255_3,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 1,
                p_value_old        => :old.child_char255_3,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                l_child_label || decode_label,
                '[Deleted]',
                :old.master_id,
                record_version,
                decode_value_old
            );

        end if;

        if :old.child_char255_4 is not null then
            halo.get_audit_values(
                p_source_name      => 'CHILD_CHAR255_4',
                p_page_id          => regexp_substr(:old.page_id,
                                           '([0-9]+)'),
                p_value            => :old.child_char255_4,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 1,
                p_value_old        => :old.child_char255_4,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                l_child_label || decode_label,
                '[Deleted]',
                :old.master_id,
                record_version,
                decode_value_old
            );

        end if;

        if :old.child_char4000_1 is not null then
            halo.get_audit_values(
                p_source_name      => 'CHILD_CHAR4000_1',
                p_page_id          => regexp_substr(:old.page_id,
                                           '([0-9]+)'),
                p_value            => :old.child_char4000_1,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 1,
                p_value_old        => :old.child_char4000_1,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                l_child_label || decode_label,
                '[Deleted]',
                :old.master_id,
                record_version,
                decode_value_old
            );

        end if;

        if :old.child_char4000_2 is not null then
            halo.get_audit_values(
                p_source_name      => 'CHILD_CHAR4000_2',
                p_page_id          => regexp_substr(:old.page_id,
                                           '([0-9]+)'),
                p_value            => :old.child_char4000_2,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 1,
                p_value_old        => :old.child_char4000_2,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                l_child_label || decode_label,
                '[Deleted]',
                :old.master_id,
                record_version,
                decode_value_old
            );

        end if;

        if :old.child_num_1 is not null then
            halo.get_audit_values(
                p_source_name      => 'CHILD_NUM_1',
                p_page_id          => regexp_substr(:old.page_id,
                                           '([0-9]+)'),
                p_value            => :old.child_num_1,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 1,
                p_value_old        => :old.child_num_1,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                l_child_label || decode_label,
                '[Deleted]',
                :old.master_id,
                record_version,
                decode_value_old
            );

        end if;

        if :old.child_num_2 is not null then
            halo.get_audit_values(
                p_source_name      => 'CHILD_NUM_2',
                p_page_id          => regexp_substr(:old.page_id,
                                           '([0-9]+)'),
                p_value            => :old.child_num_2,
                p_decode_value     => decode_value,
                p_label            => decode_label,
                p_interactive_grid => 1,
                p_value_old        => :old.child_num_2,
                p_decode_value_old => decode_value_old
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                l_child_label || decode_label,
                '[Deleted]',
                :old.master_id,
                record_version,
                decode_value_old
            );

        end if;

        if :old.child_date_1 is not null then
            halo.get_audit_label(
                p_source_name      => 'CHILD_DATE_1',
                p_page_id          => regexp_substr(:old.page_id,
                                           '([0-9]+)'),
                p_label            => decode_label,
                p_interactive_grid => 1
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                l_child_label || decode_label,
                '[Deleted]',
                :old.master_id,
                record_version,
                to_char(:old.child_date_1,
                        'dd-mon-yyyy')
            );

        end if;

        if :old.child_date_2 is not null then
            halo.get_audit_label(
                p_source_name      => 'CHILD_DATE_2',
                p_page_id          => regexp_substr(:old.page_id,
                                           '([0-9]+)'),
                p_label            => decode_label,
                p_interactive_grid => 1
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                l_child_label || decode_label,
                '[Deleted]',
                :old.master_id,
                record_version,
                to_char(:old.child_date_2,
                        'dd-mon-yyyy')
            );

        end if;

        if :old.child_timestamp_1 is not null then
            halo.get_audit_label(
                p_source_name      => 'CHILD_TIMESTAMP_1',
                p_page_id          => regexp_substr(:old.page_id,
                                           '([0-9]+)'),
                p_label            => decode_label,
                p_interactive_grid => 1
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                l_child_label || decode_label,
                '[Deleted]',
                :old.master_id,
                record_version,
                to_char(:old.child_timestamp_1,
                        'dd-mon-yyyy')
            );

        end if;

        if :old.child_timestamp_2 is not null then
            halo.get_audit_label(
                p_source_name      => 'CHILD_TIMESTAMP_2',
                p_page_id          => regexp_substr(:old.page_id,
                                           '([0-9]+)'),
                p_label            => decode_label,
                p_interactive_grid => 1
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                l_child_label || decode_label,
                '[Deleted]',
                :old.master_id,
                record_version,
                to_char(:old.child_timestamp_2,
                        'dd-mon-yyyy')
            );

        end if;

    end if;

end;
/

alter trigger halodb.trg_gom_process_child_list_audit enable;

