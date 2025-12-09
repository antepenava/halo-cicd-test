-- liquibase formatted sql
-- changeset HALODB:1764329671081 stripComments:false  logicalFilePath:HALO-Codebase\halodb\tables\gom_safety_topic.sql
-- sqlcl_snapshot src/database/halodb/tables/gom_safety_topic.sql:null:603b6468f04cca444699c42ed8b8320c99bd4f81:create

create table halodb.gom_safety_topic (
    topic_id                number default halo.gom_safety_topic_seq.nextval not null enable,
    master_id               number,
    revision                number,
    safety_topic_name       varchar2(500 char),
    incoming_version        number,
    gender                  varchar2(200 char),
    age_group               varchar2(200 char),
    age_min                 number,
    age_max                 number,
    age_unit                varchar2(6 char),
    user_soc                varchar2(2000 char),
    adr_confirmed           number,
    crscomment              varchar2(2000 char),
    rk_dspp                 varchar2(4 char),
    rk_psur                 varchar2(4 char),
    rk_rmp                  varchar2(4 char),
    rk_ib                   varchar2(4 char),
    rk_cds                  varchar2(4 char),
    rk_umc                  varchar2(4 char),
    rk_smpc                 varchar2(4 char),
    rk_uspi                 varchar2(4 char),
    rk_dsur                 varchar2(4 char),
    rk_mi                   varchar2(4 char),
    rk_os                   varchar2(4 char),
    created_date            timestamp(6) default on null current_timestamp not null enable,
    rk_jppi                 varchar2(4 char),
    rk_other1               varchar2(4 char),
    rk_other2               varchar2(4 char),
    domain_name             varchar2(7 char),
    additional_instructions varchar2(2000 char),
    entity_id               number default 1,
    last_modified_date      timestamp(6) default on null current_timestamp not null enable
);

alter table halodb.gom_safety_topic add primary key ( topic_id )
    using index enable;

