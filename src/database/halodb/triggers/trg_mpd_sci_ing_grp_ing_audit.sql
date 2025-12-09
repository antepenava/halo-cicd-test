create or replace editionable trigger halodb.trg_mpd_sci_ing_grp_ing_audit after
    insert or update or delete on halodb.mpd_sci_ing_grp_ing
    for each row
declare
    record_version   number;
    decode_value     varchar2(4000 char);
    decode_value_old varchar2(4000 char);
    decode_label     apex_application_page_items.label%type;
    l_revision_only  number;
begin
    if v('APP_USER') is not null then -- For ICSR, bypass audit if the update is not made by an end user (i.e. updated via interface)  
        select
            count(1)
        into l_revision_only
        from
            halo_audit_rev_only
        where
            master_id = :old.master_id;

        if (
            inserting
            and ( l_revision_only = 0 )
        )
        or updating then
            record_version := halo.gom_current_record_version(:new.master_id) + 1;
            if nvl(:old.mpd_substance_id,
                   '-1') <> nvl(:new.mpd_substance_id,
                                '-1') then
                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    'Scientific Ingredients in group > Ingredients',
                    :new.mpd_substance_id,
                    :new.master_id,
                    record_version,
                    null
                );

            end if;

        elsif deleting then
            record_version := halo.gom_current_record_version(:old.master_id) + 1;
            if :old.mpd_substance_id is not null then
                halo.gom_audit_char_add(
                    v('APP_USER'),
                    current_timestamp,
                    'Scientific Ingredients in group > Ingredients',
                    '[Deleted]',
                    :old.master_id,
                    record_version,
                    :old.mpd_substance_id
                );

            end if;

        end if;

    end if;
end;
/

alter trigger halodb.trg_mpd_sci_ing_grp_ing_audit enable;


-- sqlcl_snapshot {"hash":"ff9d5621bd70083b7ae8e2d092131051e0ea68a5","type":"TRIGGER","name":"TRG_MPD_SCI_ING_GRP_ING_AUDIT","schemaName":"HALODB","sxml":""}