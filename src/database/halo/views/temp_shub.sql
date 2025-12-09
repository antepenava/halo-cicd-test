create or replace force editionable view halo.temp_shub (
    json
) as
    select
            json_object(
                'PT' value pt
            returning clob)
        json
    from
        temp_abhi;


-- sqlcl_snapshot {"hash":"13da58a0641de8813ad8b524bbb517a062227e21","type":"VIEW","name":"TEMP_SHUB","schemaName":"HALO","sxml":""}