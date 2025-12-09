create or replace force editionable view halo.gom_paderv2_nslf (
    json
) as
    select
            json_object(
                'CASENUMBER' value icsr_c_1_1,
                'PT' value pt,
                'INITIAL' value initials,
                'FU' value followups
            )
        json
    from
        (
            select distinct
                gpb.icsr_c_1_1,
                gpb.icsr_id,
                gpb.pt,
                nvl(gpb.initials,
                    chr(10)) initials,
                nvl(gpb.followups,
                    chr(10)) followups
            from
                gom_pader_base_view gpb
            where
                    gpb.serious_icsr = 'No'
                and nvl(p116_listedness, 'NO') = 'Listed'
--and not exists(select 1 from GOM_PADER_BASE_VIEW where ICSR_ID = gpb.ICSR_ID and p116_version = 0)
                and gpb.initials is null
                and gpb.is_mf = 'No'
                and gpb.most_susp = 'Yes'
                and gpb.pt is not null
        );


-- sqlcl_snapshot {"hash":"926c37f6708b60e08e4ae3c300fd08fb251a5b43","type":"VIEW","name":"GOM_PADERV2_NSLF","schemaName":"HALO","sxml":""}