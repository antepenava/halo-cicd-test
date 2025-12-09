-- liquibase formatted sql
-- changeset HALODB:1764329717880 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\temp_icsr_keyword_agg_rep_load.sql
-- sqlcl_snapshot src/database/halodb/tables/temp_icsr_keyword_agg_rep_load.sql:null:a383e2eee4fa601699534218bf8b7c6924ac1d9f:create

create table halodb.temp_icsr_keyword_agg_rep_load (
    master_id                         number,
    keyword                           varchar2(4000 char),
    keyword_classification            varchar2(4000 char),
    incident_patient_is_pregnant_flag varchar2(20 char),
    entity_id                         number,
    susar_flag                        varchar2(4000 char)
);

alter table halodb.temp_icsr_keyword_agg_rep_load
    add constraint pk_temp_icsr_keyword_agg_rep_load primary key ( master_id,
                                                                   entity_id )
        using index enable;

