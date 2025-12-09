-- liquibase formatted sql
-- changeset HALODB:1764329807149 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_gom_orgentity_x_study_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_gom_orgentity_x_study_audit.sql:null:83036a393158556840896b3c6f81a975894d148f:create

create or replace editionable trigger halodb.trg_gom_orgentity_x_study_audit after
    insert or update or delete on halodb.gom_orgentity_x_study
    for each row
declare
    record_version  number;
    l_revision_only number;
    l_study         varchar2(100);
begin
    select
        count(1)
    into l_revision_only
    from
        halo_audit_rev_only
    where
        master_id = :old.oxs_orgentityid;

    if (
        inserting
        and l_revision_only = 0
    )
    or updating then
        record_version := halo.gom_current_record_version(:new.oxs_orgentityid);
        if nvl(:old.oxs_orgentityid,
               '-1') <> :new.oxs_orgentityid then
            select
                study
            into l_study
            from
                halo.view_subscribed_studies
            where
                study_id = :new.oxs_studyid;

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                'Org. Entity Study ' || l_study,
                '[Added]',
                :new.oxs_orgentityid,
                record_version
            );

        end if;

    elsif deleting then
        record_version := halo.gom_current_record_version(:old.oxs_orgentityid);
        select
            study
        into l_study
        from
            halo.view_subscribed_studies
        where
            study_id = :old.oxs_studyid;

        halo.gom_audit_char_add(
            v('APP_USER'),
            current_timestamp,
            'Org. Entity Study ' || l_study,
            '[Deleted]',
            :old.oxs_orgentityid,
            record_version
        );

    end if;

end;
/

alter trigger halodb.trg_gom_orgentity_x_study_audit enable;

