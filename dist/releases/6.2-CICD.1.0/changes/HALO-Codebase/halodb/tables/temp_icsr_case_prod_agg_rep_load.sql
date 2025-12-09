-- liquibase formatted sql
-- changeset HALODB:1764329717791 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\temp_icsr_case_prod_agg_rep_load.sql
-- sqlcl_snapshot src/database/halodb/tables/temp_icsr_case_prod_agg_rep_load.sql:null:f1ac366409cab870edca6cc34125b3c04edaee36:create

create table halodb.temp_icsr_case_prod_agg_rep_load (
    master_id                                   number,
    revision                                    number,
    incident_drug_dose_cumulative_d             varchar2(4000 byte),
    incident_drug_reported_name_other_suspect_d varchar2(4000 byte),
    incident_drug_coded_title_other_suspect_d   varchar2(4000 byte),
    incident_drug_coded_title_conmeds_d         varchar2(4000 byte),
    incident_drug_coded_title_interacting_d     varchar2(4000 byte),
    incident_drug_coded_title_notadmin_d        varchar2(4000 byte),
    entity_id                                   number
);

alter table halodb.temp_icsr_case_prod_agg_rep_load
    add constraint pk_temp_icsr_case_prod_agg_rep_load
        primary key ( master_id,
                      revision,
                      entity_id )
            using index enable;

