create or replace force editionable view halo.gom_paderv5_5 (
    json
) as
    select
            json_object(
                'CASENUMBER' value icsr_c_1_1,
                'PT' value pt,
                'INITIAL' value initials,
                'FU' value followups,
                'PROBLEM' value devcode
            )
        json
    from
        (
            select distinct
                nvl(gpb.icsr_c_1_1,
                    chr(10)) icsr_c_1_1,
                gpb.icsr_id,
                nvl(gpb.devcode,
                    chr(10)) devcode,
                nvl(gpb.pt,
                    chr(10)) pt,
                nvl(gpb.initials,
                    chr(10)) initials,
                nvl(gpb.followups,
                    chr(10)) followups
            from
                gom_paderv5_base_view gpb
            where
                    nvl(p116_exp_criteria, 'NO') = '5-days'
                and gpb.most_susp = 'Yes'
            order by
                nvl(gpb.icsr_c_1_1,
                    chr(10))
        );


-- sqlcl_snapshot {"hash":"fc9d3186b7aaf633102f01c35033361edbbcd337","type":"VIEW","name":"GOM_PADERV5_5","schemaName":"HALO","sxml":""}