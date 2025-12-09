-- liquibase formatted sql
-- changeset HALODB:1764329717982 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\temp_icsr_prod_evnt_g_k_9_i_agg_rep_load.sql
-- sqlcl_snapshot src/database/halodb/tables/temp_icsr_prod_evnt_g_k_9_i_agg_rep_load.sql:null:b96907c17dfb15db071721726621b5e338f5d9e8:create

create table halodb.temp_icsr_prod_evnt_g_k_9_i_agg_rep_load (
    master_id                                          number,
    revision                                           number,
    event_id                                           number,
    product_id                                         number,
    incident_drug_event_dechallenge                    varchar2(4000 char),
    incident_drug_event_rechallenge                    varchar2(4000 char),
    incident_drug_event_start_time_interval_d          varchar2(300 char),
    incident_drug_event_end_time_interval_d            varchar2(300 char),
    incident_drug_event_assessment_result_determined_d varchar2(4000 char),
    incident_drug_event_assessment_result_reported_d   varchar2(4000 char),
    incident_drug_event_assessment_result_worsecase_d  varchar2(50 char),
    incident_drug_event_listedness_primary             varchar2(10 char),
    incident_drug_event_recur                          varchar2(255 char),
    entity_id                                          number
);

alter table halodb.temp_icsr_prod_evnt_g_k_9_i_agg_rep_load
    add constraint pk_temp_icsr_prod_evnt_g_k_9_i_agg_rep_load
        primary key ( master_id,
                      revision,
                      event_id,
                      product_id,
                      entity_id )
            using index enable;

