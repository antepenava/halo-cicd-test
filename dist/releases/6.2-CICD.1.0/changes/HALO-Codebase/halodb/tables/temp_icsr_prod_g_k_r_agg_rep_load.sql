-- liquibase formatted sql
-- changeset HALODB:1764329718112 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\temp_icsr_prod_g_k_r_agg_rep_load.sql
-- sqlcl_snapshot src/database/halodb/tables/temp_icsr_prod_g_k_r_agg_rep_load.sql:null:b2316c3c0db6c7f9bce622997eee0c2907e3c215:create

create table halodb.temp_icsr_prod_g_k_r_agg_rep_load (
    master_id                                                 number not null enable,
    revision                                                  number not null enable,
    product_id                                                number not null enable,
    aggr_g_k_4_r_9_1                                          varchar2(4000 char),
    aggr_dist_g_k_4_r_9_1                                     varchar2(4000 char),
    aggr_g_k_4_r_9_2b                                         varchar2(4000 char),
    aggr_dist_g_k_4_r_9_2b                                    varchar2(4000 char),
    aggr_g_k_4_r_10_1                                         varchar2(4000 char),
    aggr_dist_g_k_4_r_10_1                                    varchar2(4000 char),
    aggr_incident_drug_dose_d                                 varchar2(4000 char),
    aggr_incident_drug_dose_distinct_d                        varchar2(4000 char),
    aggr_incident_drug_dose_interval_d                        varchar2(4000 char),
    aggr_incident_drug_dose_interval_distinct_d               varchar2(4000 char),
    aggr_incident_drug_batch_num                              varchar2(4000 char),
    aggr_incident_drug_batch_num_distinct                     varchar2(4000 char),
    aggr_incident_drug_dosage_admin_start_end_date_d          varchar2(4000 char),
    aggr_incident_drug_dosage_admin_start_end_date_distinct_d varchar2(4000 char),
    aggr_incident_drug_administration_frequency               varchar2(4000 char),
    aggr_incident_drug_administration_frequency_distinct      varchar2(4000 char),
    aggr_incident_drug_administration_duration_d              varchar2(4000 char),
    aggr_incident_drug_administration_duration_distinct_d     varchar2(4000 char),
    aggr_incident_drug_dose_description                       varchar2(4000 char),
    aggr_incident_drug_dose_description_distinct              varchar2(4000 char),
    drug_dosage_roa_code_id                                   varchar2(4000 char),
    drug_dosage_roa_code_id_distinct                          varchar2(4000 char),
    incident_drug_indication                                  varchar2(4000 char),
    incident_drug_substance_strength_value_d                  varchar2(4000 char),
    incident_drug_substance_name                              varchar2(4000 char),
    incident_drug_indication_meddra_code                      varchar2(4000 char),
    incident_drug_additional_info_code                        varchar2(4000 char),
    incident_drug_substance_group_name                        varchar2(4000 char),
    product_group_name                                        varchar2(4000 char),
    entity_id                                                 number not null enable
);

alter table halodb.temp_icsr_prod_g_k_r_agg_rep_load
    add constraint pk_temp_icsr_prod_g_k_r_agg_rep_load
        primary key ( master_id,
                      revision,
                      product_id,
                      entity_id )
            using index enable;

