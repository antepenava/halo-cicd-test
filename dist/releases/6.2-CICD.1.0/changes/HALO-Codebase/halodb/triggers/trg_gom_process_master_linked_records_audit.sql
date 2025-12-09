-- liquibase formatted sql
-- changeset HALODB:1764329810521 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_process_master_linked_records_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_process_master_linked_records_audit.sql:null:50aa83783a79f1a3ff52258b43585070811df172:create

create or replace editionable trigger halodb.trg_gom_process_master_linked_records_audit after
    insert or update or delete on halodb.gom_process_master_linked_records
    for each row
declare
    record_version        number;
    record_version_linked number;
    new_type              varchar2(100);
    old_type              varchar2(100);
    new_hash              number;
    old_hash              number;
    l_revision_only       number;
    title_new             varchar2(500);
    title_old             varchar2(500);
    linked_title_new      varchar2(500);
    linked_title_old      varchar2(500);
begin
    if v('APP_USER') is not null then -- bypass audit if the update is not made by an end user (i.e. updated via interface) 
        select
            count(1)
        into l_revision_only
        from
            halo_audit_rev_only
        where
            master_id = :old.master_id;

        if updating then
            record_version := halo.gom_current_record_version(:new.master_id) + 1;
            record_version_linked := halo.gom_current_record_version(:new.linked_master_id) + 1;
            select
                nvl(lv_charval1, '-')
            into new_type
            from
                gom_lv
            where
                    lv_refid = 111
                and lv_numval1 = :new.link_type_id;

            select
                nvl(lv_charval1, '-')
            into old_type
            from
                gom_lv
            where
                    lv_refid = 111
                and lv_numval1 = :old.link_type_id;

            select
                ora_hash(nvl(:old.master_id,
                             '-1')) + ora_hash(nvl(:old.linked_master_id,
                                                   '-1')) + ora_hash(nvl(:old.link_type_id,
                                                                         '-1')) + ora_hash(nvl(:old.reason,
                                                                                               '-1'))
            into old_hash
            from
                dual;

            select
                ora_hash(nvl(:new.master_id,
                             '-1')) + ora_hash(nvl(:new.linked_master_id,
                                                   '-1')) + ora_hash(nvl(:new.link_type_id,
                                                                         '-1')) + ora_hash(nvl(:new.reason,
                                                                                               '-1'))
            into new_hash
            from
                dual;

            select
                master_title
            into title_new
            from
                gom_process_master
            where
                    master_id = :new.master_id
                and current_revision = 1;

            select
                master_title
            into title_old
            from
                gom_process_master
            where
                    master_id = :old.master_id
                and current_revision = 1;

            select
                master_title
            into linked_title_new
            from
                gom_process_master
            where
                    master_id = :new.linked_master_id
                and current_revision = 1;

            select
                master_title
            into linked_title_old
            from
                gom_process_master
            where
                    master_id = :old.linked_master_id
                and current_revision = 1;

            if old_hash <> new_hash then
                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    'RECORD LINK',
                    'Link between records: '
                    || title_new
                    || '('
                    || :new.master_id
                    || ', Revision '
                    || :new.revision
                    || ') <-> '
                    || linked_title_new
                    || ' ('
                    || :new.linked_master_id
                    || ', Linked Revision '
                    || :new.linked_revision
                    || '), Type: '
                    || new_type
                    || ' Reason: '
                    || nvl(:new.reason,
                           '-'),
                    :new.master_id,
                    record_version,
                    'Link between records: '
                    || title_old
                    || '('
                    || :old.master_id
                    || ', Revision '
                    || :old.revision
                    || ') <-> '
                    || linked_title_old
                    || ' ('
                    || :old.linked_master_id
                    || ', Linked Revision '
                    || :old.linked_revision
                    || '), Type: '
                    || old_type
                    || ' Reason: '
                    || nvl(:old.reason,
                           '-')
                );

                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    'RECORD LINK',
                    'Link between records: '
                    || title_new
                    || '('
                    || :new.master_id
                    || ', Revision '
                    || :new.revision
                    || ') <-> '
                    || linked_title_new
                    || ' ('
                    || :new.linked_master_id
                    || ', Linked Revision '
                    || :new.linked_revision
                    || '), Type: '
                    || new_type
                    || ' Reason: '
                    || nvl(:new.reason,
                           '-'),
                    :new.linked_master_id,
                    record_version_linked,
                    'Link between records: '
                    || title_old
                    || '('
                    || :old.master_id
                    || ', Revision '
                    || :old.revision
                    || ') <-> '
                    || linked_title_old
                    || ' ('
                    || :old.linked_master_id
                    || ', Linked Revision '
                    || :old.linked_revision
                    || '), Type: '
                    || old_type
                    || ' Reason: '
                    || nvl(:old.reason,
                           '-')
                );

            end if;

        elsif
            inserting
            and ( l_revision_only = 0 )
        then
            record_version := halo.gom_current_record_version(:new.master_id) + 1;
            record_version_linked := halo.gom_current_record_version(:new.master_id) + 1;
            select
                nvl(lv_charval1, '')
            into new_type
            from
                gom_lv
            where
                    lv_refid = 111
                and lv_numval1 = :new.link_type_id;

            select
                master_title
            into title_new
            from
                gom_process_master
            where
                    master_id = :new.master_id
                and current_revision = 1;

            select
                master_title
            into linked_title_new
            from
                gom_process_master
            where
                    master_id = :new.linked_master_id
                and current_revision = 1;

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                'RECORD LINK',
                'Link between records: '
                || title_new
                || '('
                || :new.master_id
                || ', Revision '
                || :new.revision
                || ') <-> '
                || linked_title_new
                || ' ('
                || :new.linked_master_id
                || ', Linked Revision '
                || :new.linked_revision
                || '), Type: '
                || new_type
                || ' Reason: '
                || nvl(:new.reason,
                       '-'),
                :new.master_id,
                record_version,
                '[Added]'
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                'RECORD LINK',
                'Link between records: '
                || title_new
                || '('
                || :new.master_id
                || ', Revision '
                || :new.revision
                || ') <-> '
                || linked_title_new
                || ' ('
                || :new.linked_master_id
                || ', Linked Revision '
                || :new.linked_revision
                || '), Type: '
                || new_type
                || ' Reason: '
                || nvl(:new.reason,
                       '-'),
                :new.linked_master_id,
                record_version_linked,
                '[Added]'
            );

        elsif deleting then
            record_version := halo.gom_current_record_version(:old.master_id) + 1;
            record_version_linked := halo.gom_current_record_version(:old.master_id) + 1;
            select
                nvl(lv_charval1, '')
            into old_type
            from
                gom_lv
            where
                    lv_refid = 111
                and lv_numval1 = :old.link_type_id;

            select
                master_title
            into title_old
            from
                gom_process_master
            where
                    master_id = :old.master_id
                and current_revision = 1;

            select
                master_title
            into linked_title_old
            from
                gom_process_master
            where
                    master_id = :old.linked_master_id
                and current_revision = 1;

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                'RECORD LINK',
                '[Deleted]',
                :old.master_id,
                record_version,
                'Link between records: '
                || title_old
                || '('
                || :old.master_id
                || ', Revision '
                || :old.revision
                || ') <-> '
                || linked_title_old
                || ' ('
                || :old.linked_master_id
                || '), Type: '
                || old_type
                || ' Reason: '
                || nvl(:old.reason,
                       '-')
            );

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                'RECORD LINK',
                '[Deleted]',
                :old.linked_master_id,
                record_version_linked,
                'Link between records: '
                || title_old
                || '('
                || :old.master_id
                || ', Revision '
                || :old.revision
                || ') <-> '
                || linked_title_old
                || ' ('
                || :old.linked_master_id
                || '), Type: '
                || old_type
                || ' Reason: '
                || nvl(:old.reason,
                       '-')
            );

        end if;

    end if;
end;
/

alter trigger halodb.trg_gom_process_master_linked_records_audit enable;

