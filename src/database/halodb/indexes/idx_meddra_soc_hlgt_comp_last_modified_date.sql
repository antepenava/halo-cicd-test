create index halodb.idx_meddra_soc_hlgt_comp_last_modified_date on
    halodb.meddra_soc_hlgt_comp (
        last_modified_date
    );


-- sqlcl_snapshot {"hash":"8e4493c562ad5d5b3772830c2075efde4c4d7ac0","type":"INDEX","name":"IDX_MEDDRA_SOC_HLGT_COMP_LAST_MODIFIED_DATE","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_SOC_HLGT_COMP_LAST_MODIFIED_DATE</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_SOC_HLGT_COMP</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>LAST_MODIFIED_DATE</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}