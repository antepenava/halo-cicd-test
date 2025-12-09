-- liquibase formatted sql
-- changeset HALODB:1764246828031 stripComments:false  logicalFilePath:HALO-Codebase\halodb\procedures\whodd_load_strength_into_full.sql
-- sqlcl_snapshot src/database/halodb/procedures/whodd_load_strength_into_full.sql:null:8a6a07e25fd189912ce2eafe3edb62fc05abfcac:create

create or replace procedure halodb.whodd_load_strength_into_full is
    v_count number;
begin
    for c_tenant in (
        select distinct
            entity_id,
            language_code
        from
            whodd_c_med_prod mp
        group by
            entity_id,
            language_code
        order by
            entity_id,
            language_code
    ) loop
         -- Process all DRUG_RECORD_NUMs
        for c_drn in (
            select distinct
                drug_record_num
            from
                whodd_c_med_prod mp
            where
                    mp.language_code = c_tenant.language_code
                and mp.entity_id = c_tenant.entity_id
        ) loop
            merge into whodd_c_full tgt
            using (
                select distinct
                    mp.drug_record_num,
                    mp.seq_num1,
                    mp.language_code,
                    mp.entity_id,
                    listagg(distinct(inner_query.strength), '--') within group(
                    order by
                        outer_ingr.ingredient_id asc
                    ) as strength
                from
                         (
                        select
                            pp.pharma_prod_id as pharma_prod_id,
                            listagg(distinct(ingr.quantity_1
                                             || ' ' || unit.unit_text), ';') within group(
                            order by
                                unit.unit_text, ingr.quantity_1
                            )                 as strength
                        from
                                 whodd_c_pharma_prod pp
                            join whodd_c_ingredient ingr on ingr.pharm_prod_id = pp.pharma_prod_id
                            join whodd_c_unit       unit on unit.unit_id = ingr.unit_id
                        group by
                            pp.pharma_prod_id
                    ) inner_query
                    join whodd_c_pharma_prod outer_pp on outer_pp.pharma_prod_id = inner_query.pharma_prod_id
                    join whodd_c_med_prod    mp on mp.med_prod_id = outer_pp.med_prod_id
                    join whodd_c_ingredient  outer_ingr on outer_ingr.pharm_prod_id = outer_pp.pharma_prod_id
                where
                    mp.drug_record_num = c_drn.drug_record_num
                group by
                    mp.drug_record_num,
                    mp.seq_num1,
                    mp.language_code,
                    mp.entity_id
            ) src on ( ( src.drug_record_num = tgt.drug_record_num )
                       and ( src.seq_num1 = tgt.seq_num1 )
                       and ( src.language_code = tgt.language_code )
                       and ( src.entity_id = tgt.entity_id ) )
            when matched then update
            set tgt.strength = src.strength;

            v_count := sql%rowcount;
            halo.gom_write_log('WHODD_LOAD_STRENGTH_INTO_FULL finished. v_count: ' || to_char(v_count));
            commit;
        end loop;
    end loop;
end;
/

