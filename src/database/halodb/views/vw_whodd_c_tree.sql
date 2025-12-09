create or replace force editionable view halodb.vw_whodd_c_tree (
    whodd_c_tree_id,
    parent_tree_id,
    tree_level,
    language_code,
    drug_code,
    drug_record_num,
    seq_num1,
    seq_num2,
    seq_num3,
    seq_num4,
    strength_id,
    pharma_form_id,
    generic,
    drug_name,
    name_specifier,
    marketing_auth_num,
    country,
    company,
    marketing_auth_holder,
    is_parent_node,
    entity_id,
    last_modified_date
) as
    select
        whodd_c_tree_id,
        parent_tree_id,
        tree_level,
        language_code,
        drug_code,
        drug_record_num,
        seq_num1,
        seq_num2,
        seq_num3,
        seq_num4,
        strength_id,
        pharma_form_id,
        generic,
        drug_name,
        name_specifier,
        marketing_auth_num,
        country,
        company,
        marketing_auth_holder,
        is_parent_node,
        entity_id,
        last_modified_date
    from
        whodd_c_tree;


-- sqlcl_snapshot {"hash":"244e4adc26e85d7d06a01f4193e57fb4f612e9e3","type":"VIEW","name":"VW_WHODD_C_TREE","schemaName":"HALODB","sxml":""}