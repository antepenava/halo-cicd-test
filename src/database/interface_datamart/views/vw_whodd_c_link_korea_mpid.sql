create or replace force editionable view interface_datamart.vw_whodd_c_link_korea_mpid (
    whodd_c_link_korea_mpid_id,
    whodd_c_link_korea_version_id,
    med_prod_id,
    kr_std_prod_code,
    marketing_auth_holder,
    pharm_form,
    strength_text,
    last_modified_date,
    source_rowid
) as
    select
        src.whodd_c_link_korea_mpid_id,
        src.whodd_c_link_korea_version_id,
        src.med_prod_id,
        src.kr_std_prod_code,
        src.marketing_auth_holder,
        src.pharm_form,
        src.strength_text,
        src.last_modified_date,
        src.rowid as source_rowid
    from
        halodb.vw_whodd_c_link_korea_mpid src;


-- sqlcl_snapshot {"hash":"d1160c84ed942b20f234d81c52f1560f88210bbc","type":"VIEW","name":"VW_WHODD_C_LINK_KOREA_MPID","schemaName":"INTERFACE_DATAMART","sxml":""}