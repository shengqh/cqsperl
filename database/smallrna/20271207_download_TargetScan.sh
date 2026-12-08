mkdir -p /data/cqs/references/targetscan/v8.0

wget --no-check-certificate https://www.targetscan.org/vert_80/vert_80_data_download/Predicted_Targets_Info.default_predictions.txt.zip
wget --no-check-certificate https://www.targetscan.org/vert_80/vert_80_data_download/miR_Family_Info.txt.zip
wget --no-check-certificate https://www.targetscan.org/vert_80/vert_80_data_download/Gene_info.txt.zip

zcat miR_Family_Info.txt.zip | awk 'NR==1 || $3=="9606"' > 9606_miR_Family_Info.txt
zcat Predicted_Targets_Info.default_predictions.txt.zip | awk 'NR==1 || $5=="9606"' > 9606_Predicted_Targets_Info.default_predictions.txt
