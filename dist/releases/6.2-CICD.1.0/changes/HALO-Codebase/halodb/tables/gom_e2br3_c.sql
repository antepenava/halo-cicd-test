-- liquibase formatted sql
-- changeset HALODB:1764329650934 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_e2br3_c.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_e2br3_c.sql:null:6a4a11f881760b9a3aceda4fd51953b351b3db32:create

create table halodb.gom_e2br3_c (
    id                        number default halo.gom_e2br3_c_seq.nextval,
    master_id                 number,
    c_1_1                     varchar2(100 char),
    c_1_2                     timestamp(6) default current_timestamp,
    c_1_4                     varchar2(20 char) default to_char(current_timestamp, 'YYYYMMDD'),
    c_1_5                     varchar2(20 char) default to_char(current_timestamp, 'YYYYMMDD'),
    c_1_6_1                   varchar2(5 char),
    c_1_7                     varchar2(5 char),
    c_1_8_1                   varchar2(100 char),
    c_1_8_2                   number(1, 0),
    c_1_9_1                   varchar2(5 char),
    c_1_11_1                  number(1, 0),
    c_1_11_2                  varchar2(2000 char),
    c_3_1                     number(1, 0),
    c_3_2                     varchar2(400 char),
    c_3_3_1                   varchar2(240 char),
    c_3_3_2                   varchar2(200 char),
    c_3_3_3                   varchar2(240 char),
    c_3_3_4                   varchar2(240 char),
    c_3_3_5                   varchar2(240 char),
    c_3_4_1                   varchar2(400 char),
    c_3_4_2                   varchar2(140 char),
    c_3_4_3                   varchar2(160 char),
    c_3_4_4                   varchar2(60 char),
    c_3_4_5                   varchar2(2 char),
    c_3_4_6                   varchar2(132 char),
    c_3_4_7                   varchar2(132 char),
    c_3_4_8                   varchar2(400 char),
    c_5_2                     varchar2(2000 char),
    c_5_3                     varchar2(50 char),
    c_5_4                     number(1, 0),
    revision                  number,
    c_1_6_1_r_1               varchar2(2000 char),
    c_1_6_1_r_2               clob,
    unblinded_case            number(1, 0),
    unblinded_data            number(1, 0),
    invalid_case              number(1, 0),
    category                  number(1, 0),
    c_3_1_kr_1                number(1, 0),
    c_5_4_kr_1                number(1, 0),
    batch_number              varchar2(100 char),
    batch_date                varchar2(20 char),
    sender_identifier         varchar2(60 char),
    receiver_identifier       varchar2(60 char),
    seq_num                   number,
    message_number            varchar2(100 char),
    fupermissionreporter      number(1, 0),
    fupermissiongp            number(1, 0),
    reportedtohcp             number(1, 0),
    hcpreported               number(1, 0),
    ackpermissionhcp          number(1, 0),
    otherdrugs                number(1, 0),
    c_1_cn_1                  number,
    c_1_cn_2                  number,
    c_1_cn_3                  varchar2(100 char),
    last_modified_date        timestamp(6) default current_timestamp not null enable,
    study_arm                 number,
    report_visibility_type    number(1, 0) default 3,
    entity_id                 number default nvl(
        sys_context('halo_ctx', 'HALO_ENTITY_ID'),
        0
    ) not null enable,
    study_id                  number,
    central_receipt_date      date,
    c_1_3                     number(2, 0),
    study_center              varchar2(400 char),
    study_protocol_num        varchar2(255 char),
    safety_received_date      timestamp(6),
    causality_assessment      number,
    study_type_other_id       varchar2(2000 char),
    dev_report_date           date,
    dev_mfr_awareness_date    date,
    dev_adv_event_from_date   date,
    dev_adv_event_to_date     date,
    dev_report_next_date      date,
    dev_mfr_ref_num           varchar2(300 char),
    dev_eudamed_ref_num       varchar2(50 char),
    dev_trend_other_nca_recpt varchar2(2000 char),
    dev_fsca_incident_ref_num varchar2(50 char),
    dev_fcsa_mfr_internal_num varchar2(50 char),
    dev_fsca_nca_coordinating varchar2(50 char),
    dev_nca_name              varchar2(2000 char),
    dev_nca_address           varchar2(2000 char),
    dev_nca_eudamed_num       varchar2(50 char),
    dev_nca_ref_num           varchar2(200 char),
    dev_report_type           varchar2(254 char),
    dev_subm_required_flag    number(1, 0),
    c_1_2_raw                 varchar2(50 char),
    c_1_11_2_local            varchar2(4000 char),
    c_5_2_local               varchar2(4000 char),
    fda_c_1_7_1               number(2, 0),
    fda_c_1_12                varchar2(5 char),
    fda_c_5_5a                varchar2(500 char),
    fda_c_5_5b                varchar2(500 char),
    fda_c_5_6_r               varchar2(500 char),
    icsr_unblinded_by_user    varchar2(500 byte),
    unblinding_date           timestamp(6),
    unblinding_reason         number(2, 0),
    unblinding_comment        varchar2(500 byte),
    unblinding_comment_local  varchar2(500 char)
);

create unique index halodb.idx_adr_safety_report_pk on
    halodb.gom_e2br3_c (
        id
    );

alter table halodb.gom_e2br3_c
    add constraint adr_safety_report_pk
        primary key ( id )
            using index halodb.idx_adr_safety_report_pk enable;

alter table halodb.gom_e2br3_c
    add constraint cns_gom_e2br3_c_master_id_nn check ( master_id is not null ) enable;

alter table halodb.gom_e2br3_c
    add constraint cns_gom_e2br3_c_revision_nn check ( revision is not null ) enable;

alter table halodb.gom_e2br3_c
    add constraint gom_e2br3_c_id_nn check ( id is not null ) enable;

