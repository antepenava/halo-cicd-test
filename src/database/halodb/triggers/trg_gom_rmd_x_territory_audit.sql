create or replace editionable trigger halodb.trg_gom_rmd_x_territory_audit after
    insert or update or delete on halodb.gom_rmd_x_territory
    for each row
declare
    record_version  number;
    l_revision_only number;
    l_temp          varchar2(4000 char);
begin
    select
        count(1)
    into l_revision_only
    from
        halo_audit_rev_only
    where
        master_id = :old.rxt_rmdid;

    if (
        inserting
        and l_revision_only = 0
    )
    or updating then
        record_version := halo.gom_current_record_version(:new.rxt_rmdid);
        if nvl(:old.rxt_rmdid,
               '-1') <> :new.rxt_rmdid then
            begin
                select
                    territory
                into l_temp
                from
                    halo.view_territories
                where
                    territory_id = :new.rxt_territoryid;

            exception
                when others then
                    null;
            end;

            halo.gom_audit_char_add(
                v('APP_USER'),
                current_timestamp,
                'RMD - Covered Territories',
                l_temp || ' [LOOKUP]',
                :new.rxt_rmdid,
                record_version
            );
		  --HALO.GOM_AUDIT_CHAR_ADD(v('APP_USER'), CURRENT_TIMESTAMP, 'RMD - Covered Territories', APEX_ITEM.TEXT_FROM_LOV(:new.RXT_TERRITORYID, 'TERRITORIES', '') || ' [LOOKUP]', :new.RXT_RMDID, record_version);   
        end if;

    elsif deleting then
        record_version := halo.gom_current_record_version(:old.rxt_rmdid);
        begin
            select
                territory
            into l_temp
            from
                halo.view_territories
            where
                territory_id = :old.rxt_territoryid;

        exception
            when others then
                null;
        end;

        halo.gom_audit_char_add(
            v('APP_USER'),
            current_timestamp,
            'RMD - Covered Territories',
            l_temp || ' [LOOKUP] [DELETED]',
            :old.rxt_rmdid,
            record_version
        );   
		 --HALO.GOM_AUDIT_CHAR_ADD(v('APP_USER'), CURRENT_TIMESTAMP, 'RMD - Covered Territories', APEX_ITEM.TEXT_FROM_LOV(:old.RXT_TERRITORYID, 'TERRITORIES', '') || ' [LOOKUP] [DELETED]', :old.RXT_RMDID, record_version);   
    end if;

end;
/

alter trigger halodb.trg_gom_rmd_x_territory_audit enable;


-- sqlcl_snapshot {"hash":"34389d253e1b5e2d2415360240ac8a1177ba3f38","type":"TRIGGER","name":"TRG_GOM_RMD_X_TERRITORY_AUDIT","schemaName":"HALODB","sxml":""}