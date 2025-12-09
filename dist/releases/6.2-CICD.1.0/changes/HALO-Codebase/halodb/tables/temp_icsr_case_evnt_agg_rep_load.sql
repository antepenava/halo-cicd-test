-- liquibase formatted sql
-- changeset HALODB:1764329717701 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\temp_icsr_case_evnt_agg_rep_load.sql
-- sqlcl_snapshot src/database/halodb/tables/temp_icsr_case_evnt_agg_rep_load.sql:null:9232bc6599f7a2ac737f499ff87954246ed089dd:create

create table halodb.temp_icsr_case_evnt_agg_rep_load (
    master_id                                     number,
    revision                                      number,
    incident_event_meddra_soc_d                   varchar2(4000 byte),
    total_outcome                                 number,
    total_event                                   number,
    max_e_i_5                                     varchar2(100 byte),
    incident_event_start_date_d                   varchar2(100 byte),
    incident_event_meddra_pt_d                    varchar2(4000 byte),
    incident_event_country_occurred               varchar2(4000 byte),
    incident_event_intensity                      varchar2(4000 byte),
    incident_event_as_reported_d                  varchar2(4000 byte),
    fatal_lt_events_pt_d                          varchar2(4000 byte),
    event_seriousness_pt_d1                       varchar2(4000 byte),
    event_serious_pt_d1                           varchar2(4000 byte),
    event_nonserious_pt_d1                        varchar2(4000 byte),
    incident_event_meddra_llt_d                   varchar2(4000 byte),
    fatal_lt_events_llt_d                         varchar2(4000 byte),
    event_seriousness_d1                          varchar2(4000 byte),
    events_serious_d1                             varchar2(4000 byte),
    events_nonserious_d1                          varchar2(4000 byte),
    incident_event_outcome_d                      varchar2(4000 byte),
    incident_event_medical_confirmation_d         varchar2(10 byte),
    incident_seriousness                          varchar2(10 byte),
    incident_seriousness_fatal_life_threatening_d varchar2(10 byte),
    incident_seriousness_d1                       varchar2(100 byte),
    entity_id                                     number
);

alter table halodb.temp_icsr_case_evnt_agg_rep_load
    add constraint pk_temp_icsr_case_evnt_agg_rep_load
        primary key ( master_id,
                      revision,
                      entity_id )
            using index enable;

