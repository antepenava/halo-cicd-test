-- liquibase formatted sql
-- changeset HALODB:1764329656492 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2br3_e.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2br3_e.sql:null:f058cbf3cbe65a20c3a4210568bb9d7b224f08f0:create

create table halodb.gom_e2br3_e (
    id                               number default halo.gom_e2br3_e_seq.nextval,
    revision                         number,
    master_id                        number,
    e_i_1_1a                         varchar2(250 char),
    e_i_1_1b                         varchar2(3 char),
    e_i_1_2                          varchar2(250 char),
    e_i_2_1a                         varchar2(4 char),
    e_i_2_1b                         number(8, 0),
    e_i_3_1                          number(1, 0),
    e_i_3_2a                         varchar2(5 char),
    e_i_3_2b                         varchar2(5 char),
    e_i_3_2c                         varchar2(5 char),
    e_i_4                            varchar2(20 char),
    e_i_5                            varchar2(20 char),
    e_i_6a                           number(7, 2),
    e_i_6b                           varchar2(50 char),
    e_i_7                            number,
    e_i_8                            varchar2(5 char),
    e_i_3_2d                         varchar2(5 char),
    e_i_3_2e                         varchar2(5 char),
    e_i_3_2f                         varchar2(5 char),
    e_i_9                            varchar2(2 char),
    uuid                             varchar2(36 char),
    e_i_intensity                    varchar2(100 char),
    treatment_possible_flag          number,
    treatment_description_text       varchar2(2000 char),
    seq_num                          number,
    e_i_onset_latency                varchar2(50 char),
    e_i_2_1b_pt_code                 number,
    e_i_2_1b_hlt_code                number,
    e_i_2_1b_hlgt_code               number,
    e_i_2_1b_soc_code                number,
    seriousnessmild                  varchar2(5 char),
    seriousnessuncomfortable         varchar2(5 char),
    seriousnessaffectlifestyle       varchar2(5 char),
    alert_term                       number(1, 0),
    always_serious_term              number(1, 0),
    sequelae_freetext                varchar2(500 char),
    sort_order                       number,
    last_modified_date               timestamp(6) default current_timestamp not null enable,
    meddra_version_override          number(5, 1),
    entity_id                        number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    is_infection                     number(1, 0),
    dev_imdrf_code_missing           varchar2(300 char),
    dev_corona_confirmed_flag        number(1, 0),
    dev_covid_test_confirmed_flag    number(1, 0),
    dev_covid_test_details           varchar2(2000 char),
    dev_injury_status                varchar2(50 char),
    dev_summary_flag                 number(1, 0),
    dev_summary_count                number,
    dev_event_procedure_type         varchar2(1000 char),
    dev_breast_capsulectomy_flag     number(22, 0),
    dev_remedial_action              number(1, 0),
    dev_malfunction_flag             number(1, 0),
    dev_seriousness_flag             number(1, 0),
    dev_mw_report_type               varchar2(300 char),
    dev_remedial_action_hcf          clob,
    dev_event_desc                   clob,
    dev_adv_event_flag               number(1, 0),
    dev_receipt_date                 varchar2(20 char),
    dev_incident_classification      varchar2(254 char),
    e_i_intensity_local              varchar2(400 char),
    e_i_onset_latency_local          varchar2(200 char),
    sequelae_freetext_local          varchar2(2000 char),
    treatment_description_text_local varchar2(4000 char),
    dev_event_desc_local             clob,
    treatment_period                 varchar2(100 byte),
    symptom                          varchar2(100 byte),
    fda_e_i_3_2h                     varchar2(5 byte),
    auto_calc_yes_no                 number,
    hospital_name                    varchar2(100 byte),
    hospital_city                    varchar2(100 byte),
    hospital_state                   varchar2(50 byte),
    hospitalization_start_date       varchar2(20 char),
    hospitalization_end_date         varchar2(20 char),
    hospitalization_duration         number(7, 2),
    hospitalization_duration_unit    varchar2(50 char),
    symptom_local                    varchar2(100 byte),
    hosp_auto_calc_yes_no            number,
    dev_covid_test_details_local     varchar2(2000 char)
);

create unique index halodb.idx_adr_reaction_pk on
    halodb.gom_e2br3_e (
        id
    );

alter table halodb.gom_e2br3_e
    add constraint adr_reaction_pk
        primary key ( id )
            using index halodb.idx_adr_reaction_pk enable;

alter table halodb.gom_e2br3_e
    add constraint cns_gom_e2br3_e_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_e2br3_e
    add constraint cns_gom_e2br3_e_revision_nn check ( revision is not null ) enable;

alter table halodb.gom_e2br3_e
    add constraint gom_e2br3_e_id_nn check ( id is not null ) enable;

