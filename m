Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6425E606A338
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 10:00:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=s7hbe6zZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PjVhVkbS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U09JgZPG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=b+zVwQA/gphvuowyqtlHp8vb/W8TvPT/KKQhUEK/d4Y=; b=s7hbe6zZMLYX6dBNNlDl1sXhot
	xE5qQSGskl8fjdGkAOGKmYffxwei81eeLerjdUCvB80s+JycOiiX4EJ8YIRkaxhf6fwv/UbzS0/y7
	2hbwe86JuldF45uzTadaQ6xvCQZKGdA814pM5AKTcyDMHvB8kDS4IkHxxeVbdjBMvOj2mdGQgZFBF
	8+d2Z20JwxJNLR1RMoU4DBJfM4v4xYCFJoNS5wgpqkJatU+DUPJgEU//+bhJIXxy3AB+prhA7IAqo
	NBP9jJpWjknSrQEzL7zcR5oXpE3Y1klVOgklVj7fqXG/SZpn6FdwtBZcGlVQV1HWGBN4xchSpxYMp
	5vCktPFg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh8J-0000000Ay8D-45mE;
	Wed, 02 Dec 2026 10:00:15 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh8G-0000000Ay3r-0455
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 10:00:13 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p4jp3576197
	for <linux-phy@lists.infradead.org>; Wed, 2 Dec 2026 10:00:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	12itSJoNHZmXsOyz0pOfVHIA6BT8Max8dEVNK169yi4=; b=PjVhVkbS1FgVSF8T
	iTWy46wuZEORJk45qD8FTioIzcgonnJjtHV0+tAcrhLR4rv/j9tBRI1Qu+gzDkMT
	dPdEZdCcsqt2WPu918o5spFCOreu5O5+Mj+AbjXfxR/4re+sZ+50HXQRA/sPbhqK
	Ssp974tjsCE0ZTPoUZAD9DkXTesc8SbgbyWHJNiJ4avJcNPyxsWn5/Au75ifTuLi
	LYdfUnC7RxN5q9LyPSFl3J+D2Q6DVkLd1LsWJR3PURcYaGy4Do3th8I0aLLKS9Y7
	ymJVZcSIH/PJgHSk9qZ8eYNa0I2Iq4bN2ey7DEDjmEnSTD3roHdV6Z5hawfXLZH2
	TR4ygw==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj3awx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 10:00:11 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3846d5f54c1so14097036eec.1
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 02:00:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205611; x=1796810411; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=12itSJoNHZmXsOyz0pOfVHIA6BT8Max8dEVNK169yi4=;
        b=U09JgZPGJ40CnyyzbMMcZ+Y8tS2ounGeAEOh1Z+BkyjAi7p63MLxn8ZxU2OiqADnFN
         nsY7/nI05InIceW6EOGpv9gmoJ8frKpHlYaKzY42F9XiXp2/pLMWKYHYyZsVlCDwwlWi
         7UeyRCdHv+EwynGk9IrqgjV7avvyXgDc89/p16lKnIEgQ/cye9MHHS3zyI/EzSab0m6X
         8tpjNbEutUWGs5qHku3aExeSeI3of0PY/MH7T/n1xaC5O27l5RDDIcuhRTLyj9dTxpM2
         UsSeF1SPoph/BpcWT/M4IjCE5o0csEvejVjeEbrHMvpGVE4XtIPWP4TbR2whCld4X39O
         iD2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205611; x=1796810411;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=12itSJoNHZmXsOyz0pOfVHIA6BT8Max8dEVNK169yi4=;
        b=rc4TGcJucETWWERNYzeQ2QPCHoX4XgM0JhTN8KZ/4JVQC1B9lISi4VAJcV0OOoRyKX
         6eF2C6ws7XES+bidT/i7wVEGrHq2i3uugixYio9tuUeK/+VAZW9UG3ge7sFEEj/b2Blz
         Q1aTvJRYvLSXWSfTmt6pmz9IfTuxGbuF/R2OAIUznOmRbnyO/8hcDn7GhWVi7z+QtZzg
         8FDwuVo+HGuT7MmclZ7dxYbfpVgoY+vr6LxEzp1N6JbOSuONL+r6zdGyUxypPaqEjV5U
         XUft+ET4EdP6srU8ifGXfs5NWNl10K/rgW9E1LF9fmfaRSNMqHyxHkRwmSQz2BOpiYHY
         zXKw==
X-Forwarded-Encrypted: i=1; AL+hErEDSjj9n65zGxxkze9oZGtfzbARDP6YQhD5w2cI+NZLLMMPPVMJH2LfTrtZEvsiVtGASCPp1co0/QE=@lists.infradead.org
X-Gm-Message-State: APuU4Z+1madtkwHhmF51GbhhKt5bH+YuTbXcCWWfa3nmmjYHxRgW9aCO
	yc9lPsMfCYcoB2z2PEIP4GV6FMs/zvvHhUodWkSRG9j2ZCXUzHvTtgoDVM8plZD9X3C68eHkiYz
	lsxaIOGJhyX6HDUf5McbZa6PecViKOeBD83X2WIxb7udru0jfdc7yT2ZhOCF6qdH28etx
X-Gm-Gg: AZFdTZd1bBPytNjAXPx/QMM5QYCzDcmG8EkJla4hHY/Nt+ZlPaW0myaFMafOfZ5ud03
	N9SAYJhRIP5V/43hTjh5sBFpJW+kcwWL2YzL77wtNtF8OlXkTW/Tz0slWYr750+XdkHEnukgSXP
	kZStB9aC5mF/x0YYjiKSVh2HBgHyyeVcN6wIW2lWtpomE0GCVUMwWn3gnIlW5nw4/YshcdD1yaE
	OZ4srTO45UCKZE9AQfC3ci1tH2AVVrmy8rvPj/gPKfOOVUqEiQEJLMzuLRokFFZUox4GkE3Wa6N
	IYTpxzuJx32BjtAMHm3HZfA87SNdfM++qu/oEjqbmKVO22CcS6W/6JAOi+TEgLTeSTviuLT+oIP
	dKzXXNbZGjBzl8PfSjlDUiVzY8TUbQ4pbbcuC0r9sVj+E+B+1lhzXavT1iS73pkl88YVdq+/MCR
	9ZQilPjxIo6CQ2oKDDlq4=
X-Received: by 2002:a05:7301:391c:b0:379:f7aa:1013 with SMTP id 5a478bee46e88-3856fd59fcemr38842096eec.15.1796205610639;
        Wed, 02 Dec 2026 02:00:10 -0800 (PST)
X-Received: by 2002:a05:7301:391c:b0:379:f7aa:1013 with SMTP id 5a478bee46e88-3856fd59fcemr38842049eec.15.1796205610001;
        Wed, 02 Dec 2026 02:00:10 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386ffc4ab65sm30896170eec.22.2026.12.02.02.00.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:09 -0800 (PST)
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 02:00:04 -0800
Subject: [PATCH v5 2/3] phy: qcom: qmp-pcie: Add vdda-refgen supplies for
 Glymur
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-phyrefgen_1202-v5-2-0b2b82abf684@oss.qualcomm.com>
References: <20261202-phyrefgen_1202-v5-0-0b2b82abf684@oss.qualcomm.com>
In-Reply-To: <20261202-phyrefgen_1202-v5-0-0b2b82abf684@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, Qiang Yu <qiang.yu@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205607; l=2038;
 i=qiang.yu@oss.qualcomm.com; s=20250513; h=from:subject:message-id;
 bh=Ws2o6BOAQXaLQ+79iwlKvE/3u1Qm9pI680hmI/LxQtE=;
 b=c/RU7UzQvAOB8QqR9YyK+qMST4+o1r/giZjur3OIWKXTTNISZWJfFOTIqIfy+hkALiVshjlsG
 9ESwDhda4l+ArF3B7MzCcn408dys5rmqSXbAnu8lYkYpkJYzWDEsUwB
X-Developer-Key: i=qiang.yu@oss.qualcomm.com; a=ed25519;
 pk=Rr94t+fykoieF1ngg/bXxEfr5KoQxeXPtYxM8fBQTAI=
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0fec2b cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=m2jQVEIWa0EwQwJFt7gA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-GUID: 2ppwI4vII37qDt3PMttrrbnvJEp92V23
X-Proofpoint-ORIG-GUID: 2ppwI4vII37qDt3PMttrrbnvJEp92V23
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX/7EcUW1Y5PJC
 UFFgyLopV7jOxGojyHfcM1FT0zr2gXD+H+hBFNJnk3BYwrjjNLFp4ZuZwqPG8CcLlG/5vb8IYws
 RMm0AenhxZ71HBjE7SHS6EoHbH7G3g4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXyYoYJwQ1ECLH
 7o64JLoCdutxCEXCWG1bDWSn7FQUbnDZy5fW5LxHlb+ML+v46hK12cuHoqsqYCwtxAtw2/clYKO
 LPwTD9BWghBozQtpS1ewG/qB9giFmTPXpwIFr2mOHMi0jncdG4obNNt4MUymXkyh1Sd/4sVxPwy
 F+do9tIXYTiy7jEslWTUsf+djofdKpN+nW6v4/eDeIXm8TI9kWtIfFj/3OIx4kVVJzxW4H0oYIs
 ot0RGcXYTKJ9gZQId+IY+7IYwRSLpWU5GWWD9Li9XOm/dvFsOoaDSY6qhQRwlr2Gq0FklR9DvxY
 kSdL3cyFP5H8bBm1C6aXqaR3fGpANQe4gR48JIKcPp91Q0zg0xVOfltZWLBg1Uq7SeDtdJ5NHUg
 SXfAEBMYrG47V7DeYaLvp3mf6koe0FqbJoV0BkJ/5qAEJzquh7QoFWCPzBEyNI7HfJwpqv75PmJ
 PmAqCtKs9O1iW1uCWrw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1015 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020012_079896_037E443D 
X-CRM114-Status: GOOD (  12.83  )
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The refgen providing reference voltage for PCIe QMP PHY on Glymur requires
two power supplies independent from the PHY's core and qref rails. Add
support for vdda-refgen0p9 and vdda-refgen1p2 supplies with a dedicated
glymur_qmp_phy_vreg_l list.

Update both Gen5x4 and Gen4x2 configurations to use the new supply list.

Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-pcie.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c b/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
index 85c04c506743..e01791ab9267 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
@@ -4106,6 +4106,10 @@ static const char * const sm8550_qmp_phy_vreg_l[] = {
 	"vdda-phy", "vdda-pll", "vdda-qref",
 };
 
+static const char * const glymur_qmp_phy_vreg_l[] = {
+	"vdda-phy", "vdda-pll", "vdda-refgen0p9", "vdda-refgen1p2",
+};
+
 /* list of resets */
 static const char * const ipq8074_pciephy_reset_l[] = {
 	"phy", "common",
@@ -5555,8 +5559,8 @@ static const struct qmp_phy_cfg glymur_qmp_gen5x4_pciephy_cfg = {
 
 	.reset_list		= sdm845_pciephy_reset_l,
 	.num_resets		= ARRAY_SIZE(sdm845_pciephy_reset_l),
-	.vreg_list		= qmp_phy_vreg_l,
-	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_l),
+	.vreg_list		= glymur_qmp_phy_vreg_l,
+	.num_vregs		= ARRAY_SIZE(glymur_qmp_phy_vreg_l),
 
 	.regs			= pciephy_v8_50_regs_layout,
 
@@ -5571,8 +5575,8 @@ static const struct qmp_phy_cfg glymur_qmp_gen4x2_pciephy_cfg = {
 
 	.reset_list		= sdm845_pciephy_reset_l,
 	.num_resets		= ARRAY_SIZE(sdm845_pciephy_reset_l),
-	.vreg_list		= qmp_phy_vreg_l,
-	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_l),
+	.vreg_list		= glymur_qmp_phy_vreg_l,
+	.num_vregs		= ARRAY_SIZE(glymur_qmp_phy_vreg_l),
 
 	.regs			= pciephy_v8_regs_layout,
 

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
