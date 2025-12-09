create index halodb.idx_meddra_full_soc_name_u on
    halodb.meddra_full (
        soc_name_u
    );


-- sqlcl_snapshot {"hash":"16d58e37305782417e895baac1d8ff2f43cdbf1a","type":"INDEX","name":"IDX_MEDDRA_FULL_SOC_NAME_U","schemaName":"HALODB","sxml":"\n  <INDEX xmlns=\"http://xmlns.oracle.com/ku\" version=\"1.0\">\n   <SCHEMA>HALODB</SCHEMA>\n   <NAME>IDX_MEDDRA_FULL_SOC_NAME_U</NAME>\n   <TABLE_INDEX>\n      <ON_TABLE>\n         <SCHEMA>HALODB</SCHEMA>\n         <NAME>MEDDRA_FULL</NAME>\n      </ON_TABLE>\n      <COL_LIST>\n         <COL_LIST_ITEM>\n            <NAME>SOC_NAME_U</NAME>\n         </COL_LIST_ITEM>\n      </COL_LIST>\n   </TABLE_INDEX>\n</INDEX>"}