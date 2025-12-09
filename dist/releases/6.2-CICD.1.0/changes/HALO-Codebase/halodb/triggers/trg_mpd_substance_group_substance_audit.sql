-- liquibase formatted sql
-- changeset HALODB:1764329877068 stripComments:false  logicalFilePath:HALO-Codebase\halodb\triggers\trg_mpd_substance_group_substance_audit.sql
-- sqlcl_snapshot src/database/halodb/triggers/trg_mpd_substance_group_substance_audit.sql:null:226c85f19ab35df9a34c71ddc6ce101ca2f5c8e3:create

create or replace editionable trigger halodb.trg_mpd_substance_group_substance_audit after
    insert or update or delete on halodb.mpd_substance_group_substance
    for each row
declare
    record_version   number;
    decode_value     varchar2(4000 char);
    decode_value_old varchar2(4000 char);
    decode_label     apex_application_page_items.label%type;
    v_master_id      number;
    v_revision       number;
    v_revision_only  number;
    l_revision_only  number;
begin
    if v('APP_USER') is not null then -- For ICSR, bypass audit if the update is not made by an end user (i.e. updated via interface)  
        select
            master_id,
            revision
        into
            v_master_id,
            v_revision
        from
            mpd_substance_group
        where
                mpd_substance_group_id = nvl(:new.mpd_substance_group_id,
                                             :old.mpd_substance_group_id)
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
            if nvl(:old.mpd_substance_id,
                   '-1') <> nvl(:new.mpd_substance_id,
                                '-1') then
                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    'Substances in group > Substance',
                    :new.mpd_substance_id,
                    v_master_id,
                    record_version,
                    :old.mpd_substance_id
                );

            end if;

        elsif deleting then
            record_version := halo.gom_current_record_version(v_master_id) + 1;
            if :old.mpd_substance_id is not null then
                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    'Substances in group > Substance',
                    '[Deleted]',
                    v_master_id,
                    record_version,
                    :old.mpd_substance_id
                );

            end if;

        end if;

    end if;
end;
/

alter trigger halodb.trg_mpd_substance_group_substance_audit disable;

