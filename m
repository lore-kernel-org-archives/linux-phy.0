Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B808606A31A
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 08:51:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UWUQr+PV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vob3o2Z1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BmCKS3DO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=v2ay3YNaYds6O7VN+hG4mb1MZta3sGPjr+mO/1/VMDY=; b=UWUQr+PVywmuFkBDgxtGdE0ocZ
	0o27f7PHV2BLQy/5VBRj6yqDsAqPGEsY7h1nYwu8RYm/qebYdLskXdbIHbvA5rpXb9s+IlTNGkqSZ
	Bo1ra0v7l9dREphNb06Qf4bpwZrGMnF0ZBP5T6PM25FWSouXrFR2gHJtD2aX7oNhb/hYU0Kgy8xNv
	+fthEP3AoJ9oTtRa8fJ74Fu/7QHVg76rE3iACmOvzHTChINd3AXVJ6wHqphp4JouOlljsGXSZphCM
	rg2T4az9x1+v3apcKN6kJIHlOfrcbRPanhIkCMqjv3PK1BnBhyhB1S8yewD/lG4cT97Zq448dpBBq
	soPF67HQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvaj-0000000A9NO-1YuZ;
	Tue, 22 Dec 2026 08:51:29 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvah-0000000A9Mx-14I7
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 08:51:28 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5V3E51518788
	for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 08:51:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Lj8cbvbc6vmcn/IB1TGADa
	QJ63LiLN4M4strxItKG7Q=; b=Vob3o2Z1DisPfqJt39NSe/OWvffYjcUx2Ud0rz
	9nwIxkSe4eGzp7wM+oL/2FUL6RfHN0KTeSqhQ2wWpxHCopCdOHblWIAi2Z5JcwcK
	/kh4xIMaXnEfcG9uSd78Jy9POlYmh3gszgg992dLSL1GW/B/UpZ04DiZ/FXXSAh4
	k/D6SEtg3xmzbC9yfg4VD64VuekhvU8X7gFNp0t01tyyYsSmzcI2oK8ImxXvRngX
	IvXrcbwSeFuo8HsqVEh+COHhGt5nU5tJMs5A43+hVpD027XdZ4jbESh8GuzlZnPm
	Waz+3aJRFGLGXZuqxiKmbWrHu2O4RarxEkJ0UYOZgqsSo5Tg==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbvat0pj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 08:51:25 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8bfe396acb4so484506b3a.1
        for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 00:51:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797929484; x=1798534284; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Lj8cbvbc6vmcn/IB1TGADaQJ63LiLN4M4strxItKG7Q=;
        b=BmCKS3DOxuZAdS0/q4dgEjgSzO5J4s2MQIRFaEfej3Eli0fzZeqrBsQCaPy7HIqU0r
         xa49L4/XVYdnCSiAuVanZklaqAkYYrf0B+CKiklS8ycH4nNCbQh3gMHZPvpAgyesOZgZ
         0m51VY+hSDIoVRHy64RdSAkOObICQcM3StWFiJZhF+l9PZXil2HzyJdNASz3Qi8EKP6T
         FE1eNRivrm+0jzDhx/oDtq7xgF80bkfzaTEweGeZHMnoLPZu/cEDgBZHMoLkSK3Ah/Rm
         oZ0thBUBkO33yJua3FPnaWW6/UQqGKH+NwC1d7ghPcNSJu0OthoPdUoI8jPXrpeln0Tr
         eJIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929484; x=1798534284;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Lj8cbvbc6vmcn/IB1TGADaQJ63LiLN4M4strxItKG7Q=;
        b=ov2dDK1g3PoHuamVFS8uso778QvyNIJgTXJAN/u7xWbIU64s86Shyxgm1Hb+PbDG52
         mk2GAEz5A7eEnBhNlOtLaURSVKkBW+m5CcEadPyHf0sPd2vBrI9GSGi5Yc2DckMEvUgy
         fis8Vz//Ycc6GrIUuzFzQvWkpqlJt6y9VhCd8qXtQYDFIx1VBs/kjbvHIiHeKIBD0b9+
         IUUj6Yv9rmP2W+cbyURPWbwZTA1A0LZBvz1r9PE91JlzoQo/Pal/gvcvRKChJHhr5vNl
         n3witQEigQ0LzShA/A9kVNvM8ZG+MzKfpLuwFRs0b3QkN9B9X3qhKOwt4BsAnPN2lo9o
         LXJA==
X-Forwarded-Encrypted: i=1; AL+hErHKclnzzV6vwf5GS33j6PFzvIgLTyDu8MYrBOv1rLVR1rpLr/9C4ZUDc/iIkx90erzux7liTCbLYUM=@lists.infradead.org
X-Gm-Message-State: AB4q+uGrKHE3QSZk/RwaRCSII2i+Aw3V/0635tbk6wM4p0PAT/4fu8z2
	9F2QKehTvEAdVdBTq0KJPQfw2BrwMU1xxYcDBcZSv//K53dzFl85VHYtDR8wPudDUWByxGUITbm
	+AReby2QuHV+F3l/G6HqsFxjV4dcI8AnEdiQ8fnuAWSCyYpnssT4HvRVQYnT+F/SwwTK4
X-Gm-Gg: AZFdTZc/p1JTBQFJv/FNi3KmRGWZv9CYMGuqV6/UePGOFV6JIpsiKACQxU3SRWFWPmq
	qcaedHepEOZAj0qhsl4IqCZvfbbGrLIZJEtwqU1IaEvI67hyXKgPIjzk1BSYI3zhef0y0jsFeGZ
	H3yF/Q9PLYFS4oeHBVF/G/TesXmcgM3h9OaKVXX33QT2Ulha+tZ4/YvBgU0TAUx3Q9HwUWnkkhN
	sP76U4DrUdpQaSPbHNHgLpaDMiaSMyVeGsDONe4fVtA4x985DNVWUJ5yaikA2/Eq4bQExTio833
	3NFsc4D7WGw6Lw/HhFHAuWF/NtyJG5HKKqol1e7b3bz/5Xp+nUkzSm91F7HcmyFYnhy8y/f8BEm
	h57p68rFnTPOtvp++ueI3RMx+SzNE2woyXAUyIZrmcqvkzQlXONVxL27tWpP8iLZ68+Qcm9lXDf
	i6aQYb8pOBso27Wftf/8QMDNIr
X-Received: by 2002:a05:6a00:27a1:b0:898:22b4:c8c8 with SMTP id d2e1a72fcca58-8f274c0c3cbmr1408106b3a.2.1797929484548;
        Tue, 22 Dec 2026 00:51:24 -0800 (PST)
X-Received: by 2002:a05:6a00:27a1:b0:898:22b4:c8c8 with SMTP id d2e1a72fcca58-8f274c0c3cbmr1408075b3a.2.1797929484052;
        Tue, 22 Dec 2026 00:51:24 -0800 (PST)
Received: from hu-hsreedha-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm7938876b3a.35.2026.12.22.00.51.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:51:23 -0800 (PST)
From: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
Subject: [PATCH 0/3] phy: qcom: qmp-pcie: Add vdda-qref supply for Nord
 PCIe PHY
Date: Tue, 22 Dec 2026 14:21:16 +0530
Message-Id: <20261222-nord-pcie-vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAQ6KmsC/x2MQQqAMAzAviI9W3BFVPyKeHC2ai+bbiCC7O8Wj
 wkkL2RJKhnG6oUkt2aNwcDVFazHEnZBZWOghjpHRBhiYjxXFbyZF7ySbNh7bhsZNudlACtPk/r
 812ku5QNlmsnfZQAAAA==
X-Change-ID: 20261222-nord-pcie-vdda-qref-7bd40e8f1be8
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797929479; l=1699;
 i=hariharan.sreedhar@oss.qualcomm.com; s=20261127; h=from:subject:message-id;
 bh=6vxcw40OKB7n0BMNz9QG3NifiPavvhDIu+DD5T3SgDM=;
 b=pj2hiDESURK/dJIZOQSpuNpiSAwg5+KDfB2OKpDH4OVe+/vxBvqmkaHK/ZrL7Eyh+ntZnX1DS
 q77SSi6Y7zJDtV22Uzj1TVKoaGTTimI739/R9UPHwv5pbvlLdgxteHq
X-Developer-Key: i=hariharan.sreedhar@oss.qualcomm.com; a=ed25519;
 pk=IQIpQ+cgN/94LwyXI6ZP0PWPyUZmrnRMQYkbY4j7yhs=
X-Authority-Analysis: v=2.4 cv=NZtzRGD4 c=1 sm=1 tr=0 ts=6b2a3a0d cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=on1cPaJY8-k0UdQV-yoA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX3l9IP47Z/k1n
 hYktoitBhdoIeqEknVpvAk8YB7/TPAn6QgauBWN/EClQosD5oLNxj3pTlVwaeXVPBlUzpYijTOv
 OHeK/od5f+DVZAPNwUonvKzy0Ro0qudpCngiEi4SCs0aUiwuy+Hoh3Vjcwazcd7KbdB2C6xkLpC
 FhTvq3RBIoGhH7LuU7QAv63MmSD5e1Zem7JnLW1klKVhfQaTIf8+VwlxsRKNllkwqAlBmgxms6z
 fpCY20IUP4JMlSofZBHYm25Jcl6t5iIKa9NTSo59NqtDF6W8/5QAYGZX4YJIaRs3sUn1PyHr7J0
 th+gZJTcEXRxRNTZHm3VSV4PE38zUeDNBGFg13zDwflYv3AGVc+1voZAnuC02/+W+BAYkLq+OCi
 d1is9ldbBOIy8U3t1HgO4uu1KtJxrtYNHDI41R6MaD98S08K28e9b/XA7tGfTFDPAARFjc0HDFe
 MepXsu2zxRL3tVzQ4Iw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX2p4D0DSHWceh
 d+pDad8ExZh8bGDRCGb654rD56ZQisvQ50POP3OiTuJPEV67O1vTxUGqocehtygOhq0twDG+dkx
 YlAUYlIrKiXdQEaChWods7CU0u2Tc4k=
X-Proofpoint-GUID: sMTqv9bB4AiujrChDxQYg_05gcPa3vKC
X-Proofpoint-ORIG-GUID: sMTqv9bB4AiujrChDxQYg_05gcPa3vKC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 spamscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220018
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_005127_421250_95BA4191 
X-CRM114-Status: GOOD (  10.34  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The reference clock of every Nord PCIe port is routed through the shared
  QREF (refgen) block. This block has its own supply, vdda-qref, which is
  separate from the per-port PHY and PLL supplies. The supply is currently
  neither described nor voted for, so the refclk is generated only if the
  bootloader happened to leave QREF powered.

  This series fixes that:

   - Patch 1 documents the vdda-qref-supply property in the Nord Gen5 x16
     PCIe PHY binding.
   - Patch 2 makes the QMP PCIe multiphy driver vote for vdda-qref in
     every Nord port configuration. The QREF block feeds the refclk of all
     ports, so it must be powered even when only one port, such as PCIe0,
     is in use.
   - Patch 3 describes the supply on the Nord RRD and Ride boards, fed
     from vreg_l2e_0p9 like the PHY and PLL supplies.

Signed-off-by: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
---
Hariharan Sreedhar (3):
      dt-bindings: phy: qcom,nord-qmp-gen5x16-pcie-phy: Document vdda-qref supply
      phy: qcom: qmp-pcie-multiphy: Add vdda-qref supply on Nord
      arm64: dts: qcom: nord: Add vdda-qref supply to PCIe PHY

 .../devicetree/bindings/phy/qcom,nord-qmp-gen5x16-pcie-phy.yaml    | 2 ++
 arch/arm64/boot/dts/qcom/nord-ride-embedded.dts                    | 1 +
 arch/arm64/boot/dts/qcom/nord-rrd.dts                              | 1 +
 drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c                  | 7 +++++++
 4 files changed, 11 insertions(+)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261222-nord-pcie-vdda-qref-7bd40e8f1be8

Best regards,
-- 
Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
