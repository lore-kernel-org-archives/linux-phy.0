Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 944AD606A32D
	for <linux-phy@archiver.kernel.org>; Sat, 19 Dec 2026 01:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=es0setcl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V/toplMB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eNWzQ11h
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xweF2T+JCx5mrN8fsYwx9SlGeT0ZHvycwfVLxqZ/Hzs=; b=es0setcl8ayM+iEUWgF5oJv+TP
	gelmiStd+UwkFcahHOX7MnkhJY6U/0PcKnUb2Aj92IWNqOgWEcGaxt+MG8KCHjbHPklcV2SOJZcLZ
	7oh2j6i1xaee0lULZiqpgJUEUAiD0LrRIIC0uIKjXL9NI5rwIiDXQlXWNixuEVVmPSC7W71oOQGDA
	HCKzWXTre5Q6ZmMw+TnNFXtsR2bSGIfKG5XzOTdR9+IphEz6/szLlv2WzYhrP6Nypc079iIlgq6Z8
	BlsXA+3H/eqeC3WocBjIrhEv3iYIPx0+vyR/RLIGFqdDKp0W/nYtTVmO8+w+cqPweVsMbXVj/G37+
	gCrYhYfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejLi-00000003teE-0nqI;
	Sat, 19 Dec 2026 01:35:02 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejLe-00000003td0-0SAM
	for linux-phy@lists.infradead.org;
	Sat, 19 Dec 2026 01:35:01 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINRktF864617
	for <linux-phy@lists.infradead.org>; Sat, 19 Dec 2026 01:34:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4DR84Hjdl/aJ8Rj/Pjy9koW1en2S4MlcY5OUdRkahNY=; b=V/toplMBMsjiwxtY
	JaoO+Ll0ndHCS4MFkQsBjcRMOq9jHMO58MXXHonOH2yWqnaKUB3p9n2W1l54NV5s
	7KK/BVQqld27dcRqtvSBW7bRrYbryCSAHQRB7O16mN9tOvyo77D/CKvHWoJurF3V
	e12nlz6JSNrjrkptMeKEmKz3WG+jt7p2qg2u5AdcuKP4mHVAJBIHpmLR4swLXfSt
	Xc2CWGM6epoEGFetBXBMr+macUWmG74y8s602If6T9o0aK+ohlvaj8so2c6CmUnS
	ATJOeq14cxUZxJDp38a++Oqy0zMg9uYxKH326BV1WpBb2u3eNTmue5Z6XZYzu2yp
	iYLfOA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbc439-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Sat, 19 Dec 2026 01:34:57 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce1a8390db8so1042446a12.0
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 17:34:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644096; x=1798248896; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4DR84Hjdl/aJ8Rj/Pjy9koW1en2S4MlcY5OUdRkahNY=;
        b=eNWzQ11hEs4XWmFXzUUgtZKAnkwLQ3OX4CeOzbEFybG/Gf2agIpvXUVDjcsWyocfP8
         cg5FaPqG2WkPGXP8CXqMXVAH13COcb3oZxgY1K+MHFO4kqCP/SH7zBPiyGS+MaV7q1zF
         K7rVXu7NLBpl3KkysNHAzbg0kw8Rzwi3HpZ7tJrGVrOYN7ngT4yjOfddCuAWf6n2QU0i
         nC92SDw3/OJacGknDOsxrFUZW6uNPFOkUrPxaeZOxBKOQQZHqFL3eKIim08e7xKlLaiN
         3bCO9+ef2HNc6d3ZH4ik+Gq0molofr7UmVC3DCRP6MfOLCJlJNAbmSUs7VfVy3xetl23
         pp1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644096; x=1798248896;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4DR84Hjdl/aJ8Rj/Pjy9koW1en2S4MlcY5OUdRkahNY=;
        b=bYHDc7dtIF7yzdgcR2HastJD6XBReDwefddhFokyY466cENcUk8pL9tEKCUCZJOqM9
         eudAcAwsGi0ICarKh8/ki7lT8/3wSKQwFcvVdPpEfcMlGhI579jnMy0+3vo8XQxMcCYI
         c13sFBRqt0Wjc+i9pcyiLnpaPNNJhsO7JUGlszXp/cJOYAuo0JS3vU0P7Gt6hCVbwoh7
         UfzdsJxAoQgKer6WjAWGb4scjoYFt3sE5SPoRF2KGHVq1mJLmis5kjiMOt8yxgAlWHdS
         tDxMNt+ACBfuSNERf0P6mI60jIFamd3CFLV88ynIghJ4gtMTKZtVBz2dAhyJYrSQN23s
         +nAA==
X-Forwarded-Encrypted: i=1; AL+hErH/t4wWgV5a01hUmKf2IM+kdKXmhRonCo5JJSsC5Qe1ef3TlfJG03Q8SBin9T+75wNOM6q6/yswmWE=@lists.infradead.org
X-Gm-Message-State: AB4q+uGo0rPR+7WtGXHpeM6w2S7j+R6CbUwmUAZ5fjLN7AfXkYc2Lknv
	T180kcSshvFT21VwwFgixfg8wmmMdcXKE+utNZBwm5o0/Kk9LPTQd3gn1Mf+nkNXXvzFpOD3Zzv
	gRYRcNPn4WpTVkYtDz1sZIofeuMpho01JmRNC6nHb0F2qjOF+f6ZiRBupjy6S1FJFu37S
X-Gm-Gg: AZFdTZd3YMc32aO8zyJzQxjUZGGGiGWWIhpsfO3LtcVNq7K8YbRFqFePPtYI7htszJN
	KF2jeYRd5jLK98vBKo/h6LX/x4Lq2pFbkgCuumYvjcaXLLgL84w7CwCfBKcuomYFvbvOaWs3YBm
	TViihhH+tw82uODN0Kugnl1Kc6WCe8jfvyOS9SlxTwcNou5HBkwX0qww/ZN5OadFvAgtzMaLOyH
	uppmIfOv7CXx0aODi8NauFi1f2NeFRoHyGD9IPv/1SjrcA5D/tcUJ0ojn1WxQUdgkxPvc/JW0Rg
	MAJar/Hlm7+AkjDUmpvSDD29+nSGG9jg065k3qHmxxBKPyPRyeu8qsysDcC3IMHoyQp/LdVnEPb
	pnw6/LK4kTCCJJW9hmge0Ot3eN8pqlIO8BHrhQOU/WHf9GdLDmOq/jDcxcvPfP+67+LCwn2LQ+d
	9DWa4q83xnRDbvFjOvfY8=
X-Received: by 2002:a05:6a20:c893:b0:425:c61d:ba65 with SMTP id adf61e73a8af0-42cb38a101bmr355594637.6.1797644096199;
        Fri, 18 Dec 2026 17:34:56 -0800 (PST)
X-Received: by 2002:a05:6a20:c893:b0:425:c61d:ba65 with SMTP id adf61e73a8af0-42cb38a101bmr355561637.6.1797644095713;
        Fri, 18 Dec 2026 17:34:55 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.34.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:34:55 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:37 +0530
Subject: [PATCH v2 01/13] PCI: epf-mhi: Pass the actual number of MSI
 vectors to pci_epc_set_msi()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261219-nord_ep-v2-1-1e2287dffd23@oss.qualcomm.com>
References: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
In-Reply-To: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Kishon Vijay Abraham I <kishon@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Niklas Cassel <cassel@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=1197;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=oqDwSMQgr6AK+bPqccG67m4h0phy0oFpUoXOdOLOI6s=;
 b=H8ryA54Xl6yScK0eQMj+XpXnlDd5LfEPj6y2feT6SCSiLVz20GM/RkvJXpbbKwpVBpuGh+MuC
 tSDSDZinQzhB5oYm0GvlwdkY8z1wzSyMUldr7oB8qqnBPP6xc2+lWfe
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: 6KBzLIZquPG1brW6buzA-xX4uS4hJNd0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfXyO6C72M0BHUP
 dkAFtZlPrW8EjYSj+gJPruk9ePC3jLGhRreSJDkdPYmer3fSkJ9JDDhCKgnJDnsrmZWXJbKUX5P
 eHoeOWFkWfomRP5xgaF4chD7tiXeIco=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX+67nLdYH1Rq4
 NHytOOMgeHqIjcucHRgI+T2c/0RhuFHIGQZidjH0fyCmCLIzMaopGzLC/1eR/rMI7PHfmvIV/Lv
 9weCq14Xk1SvAbbfsS1LoGqdZcVe2RG/dVO9QBzquewa1DEa3J15TmZmcSncZNRL3W8b5TCOAXs
 0bozaL9ctE1iM3uufKYUurb/hPxrgwDKPT8llvTACkZCLnQ9RVQUYAwpPDEvp/FJwYR4iLS+mkJ
 YEwjKGbozBe6HIfWrLFflzx0A5wKzCHDMTVPGX8mEyr1VkoZaRXqyDo+Fe1lXICXNNflUQ/Mx0u
 Ybel7a+buyvBWcAE225Hgb7v3OMqFbBU6wKIzMXWQWRTy0Cr78X70fOoRzOzrZzbeVdfk6mArxr
 CEm504qsLF9P6pObYGMxZHvs4fSlCy5Ln7YRFX8VTd6u8HvphpDe7icEdLhGzBsDD3SsGyTTes4
 t5FKs+OrxGH03QG03uw==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25df41 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=-BGyM8POLA_osPWRVsoA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: 6KBzLIZquPG1brW6buzA-xX4uS4hJNd0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190005
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_173459_013716_B3AA7FF6 
X-CRM114-Status: GOOD (  13.17  )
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

pci_epc_set_msi() takes the number of MSI interrupts to allocate, which
the controller driver encodes into the Multiple Message Capable field.
The MHI function driver instead passes order_base_2(info->msi_count),
i.e. an already-encoded value, so for msi_count = 32 the controller
advertises only 8 MSI vectors.

Pass info->msi_count directly.

Fixes: 1bf5f25324f7 ("PCI: endpoint: Add PCI Endpoint function driver for MHI bus")
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/endpoint/functions/pci-epf-mhi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pci/endpoint/functions/pci-epf-mhi.c b/drivers/pci/endpoint/functions/pci-epf-mhi.c
index a633e47edf2f..52cfffcfd5ca 100644
--- a/drivers/pci/endpoint/functions/pci-epf-mhi.c
+++ b/drivers/pci/endpoint/functions/pci-epf-mhi.c
@@ -730,7 +730,7 @@ static int pci_epf_mhi_epc_init(struct pci_epf *epf)
 	}
 
 	ret = pci_epc_set_msi(epc, epf->func_no, epf->vfunc_no,
-			      order_base_2(info->msi_count));
+			      info->msi_count);
 	if (ret) {
 		dev_err(dev, "Failed to set MSI configuration: %d\n", ret);
 		return ret;

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
