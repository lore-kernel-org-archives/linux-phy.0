Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A951B606A32E
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 06:10:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2DstJ4f2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=piEfcq4s;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N3g/tucb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4qLc69/mo+PJ6JYJyvzm22Kx5mue76SuvtLmdDtd8Eg=; b=2DstJ4f2Pp+tGdM0XVeTID8LCE
	rUDuSruwiLo+FQZTu3egl2AIvJP7dqsMAaNu5FFBmraR9FkeDlhhVQtOF5lKBqQpDYBiT6uCbp8o+
	2NBKTJMkDX4rDDvNiJZnVlzL963eAzoePUHS72hIf9Y4ShMnhhAT0XRecg3h1PO3Pvna/WOUccxr5
	8PQ2mC3Eu0vjH0NJKCo6YW+PqPcvAX+zmTunpL5PB9nCm2fAipthZ3JeXwn21OLD3N2TKz+L6ETsT
	y5VReXxLcEh267H80b0rq1X4LJyoqJQmYnLdeobYqY30A1Wy6l2EKktQ1kHSRAmMRiYnMJSKOrjp2
	XcMRWoXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRAc-00000001Hzl-1MDE;
	Fri, 18 Dec 2026 06:10:22 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRAY-00000001Hy2-0Qx5
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 06:10:19 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3b42p938189
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:10:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3AWUT8bHbh4XGDe1sjjoSFIuvITaFWWg+zwuJf70ATA=; b=piEfcq4sIc3rjQmI
	HDbjB1905vxFbEuix389JyHNOx1qWVwbtazT1s8fWv5VmiefRmgjYRo+CI38xte4
	FKfe2riJiGDRe22GL9a7+rjzRUITovrXpFrmguX3D4A5oOi6go845lb/FiyMkfq3
	1kJ7lzeOTIMkJvoUdIW455mSxXUB+sbuEHmZzUTHR6JAJLWD1u1fg1d5F1hAig+6
	F28FNV8gcqLI56OX9xNYJHE6NO/1cmWBNn7GhT56OYqKlY+8eHkOdujsYx1l4Ruu
	MxSFrc/Pf/5cxmE4WL7fcottUGAJVmZJwhOZyHgN01Fxg+T1WPKmkaelf060M4YB
	kiQPyQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmum58tp2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:10:17 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-923c0d7e5edso30233406d6.0
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 22:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574216; x=1798179016; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3AWUT8bHbh4XGDe1sjjoSFIuvITaFWWg+zwuJf70ATA=;
        b=N3g/tucbiLk9r43azwOlGl7xzWANrx4XNJxtWFKOqR2xNLuVTkgeP3/tGTzPZQCP3r
         E/6aIEaaiJYDOhD31W16oVF6VYvsNgHaU7Nx1NZthfnOIrIZQHnSIFSzy2b7tAKUqZUb
         StQwPSSSeqKmDW/z6nWRNxlkb16FKUU/wLr4c+8mdZg7SgzUWH7lpSEVhuGw8v80ADtX
         JzGnl4vILeG22uPDl3I/0hB/LJ/MizfvRJh6qRhbKn70542Z3TJyH8PXcfWmO1k4GxU1
         86H9nuvpwDnVXHOkd3aliIX2QZd2nOP/aWgPQHI9qJyU5GOPl1xOXU1B/aHjEXP/fUxA
         wq+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574216; x=1798179016;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3AWUT8bHbh4XGDe1sjjoSFIuvITaFWWg+zwuJf70ATA=;
        b=WCv9G16KI1Oc4H9d9EVWHld9RZQk0QJWHVvkrNYKUfSOnY3d3tNjpIb1z2hUzKGNck
         UdiMoivkOZ8NJ4iCK/ikuuHVLyTbtrGY2FiDGYXpOapRyfX66pqD37rTYsgGTqQuuNVm
         Sbxw5EyfCSFqzAj6n9GS/ZnOYz/DPfEtBe8Wtde4quodrA/1Ku7k3TsBNkZE+mVlRkY3
         Rd4pv0mgBkVyL/0OYLRNmqFNDZWhOizKwOfhm025aJFPL1rhHCxSG5r7CotlMdjpo8K2
         EgySNiUVgtT+b5puGCznR97FfKUUX17dOe1rfKCROfXHDUjTr6tfyk9cxQAPXZDU95EI
         SaZg==
X-Forwarded-Encrypted: i=1; AL+hErHJEJKiWCiAzoBQmkrkRLcXXeEVhMnA2UGDsYdP4ZAR6SYVt+4Zqd1lgLY2l04eD5uMF83mJHJ/n90=@lists.infradead.org
X-Gm-Message-State: AB4q+uFHAGLhn3XESsASqj/v4yTwpR0bNKSzy3WXOo1TnfbPZa5Jh0T9
	GoNrUcxekzzsZ3Vl5i3aRXQTIkBoC2hqe+WlP49wgQvziD0bNmNquQzX+qgxlO0g4rQ0m1hpCaw
	AXSj45IMudcJqjrylA6gg3hQ2/stAlreDK2OyN0cUmd4v7JNkLTXdw4GuXrcK7pu8dt8Sxa8cPE
	T1
X-Gm-Gg: AZFdTZfz0pI2WAx60oI0JaZXFkJMOEQW7GP3no+ib3UWXl+hKRpNAbqNT8UqDBctg6h
	3L4XASMYfPB+jQbRmPsiydU5VlcRKUXzif0RYLzVY/qZK8h/CooevTKEgenyRjF4DQ4fyEbMFAa
	BzKUbcvbBiFMGb4ey9+wdb2T2vQfodT5XbNiQoCgTAaJs5faTMkYZ7WtkM9Oluwk7LWbfyd9Wh7
	Sj+p3/v/gn6Bbb9gbtmXDy74QcP1+VCtqOV0T+VQa6PgUTnNhdTGMb+yGk8XoaSbWNiP6oNX/h/
	4JV7ki5V6ulFp8QWnFPiq3BttXLqM9X5WXXGfq/5ghCdPKLpJwKnzAl9OaBmT4W88p6by2Irv23
	8uB8vN9hPDokmh5AIfPTDSzHhEpV+PVqSRSufzo8GnJpJfyV/tjlpAsHvyWwH9nZYLn34ui5aAg
	mKJRsY8nKjPqMBYQWNITiqhOjIowbEN+i4OduTyO1IQFJ69LrSbaQUiTCFhcntAWgYBeCYOdrC
X-Received: by 2002:a05:6214:19cf:b0:921:64fb:4b22 with SMTP id 6a1803df08f44-924533d8d85mr81710606d6.28.1797574216189;
        Thu, 17 Dec 2026 22:10:16 -0800 (PST)
X-Received: by 2002:a05:6214:19cf:b0:921:64fb:4b22 with SMTP id 6a1803df08f44-924533d8d85mr81710266d6.28.1797574215594;
        Thu, 17 Dec 2026 22:10:15 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.10.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:10:14 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:38 +0200
Subject: [PATCH v4 17/17] ARM: dts: qcom: apq8074-dragonboard: enable the
 USB3 host
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-msm8974-usb3-v4-17-c57330e55b5e@oss.qualcomm.com>
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
In-Reply-To: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6471;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=SuwtWCqwwybXaG6bD9tieihIDB3q9fbfEJJClBN6yf0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4khcB7TuFpL9rn30+1+h99P9mA145vS6SpS
 Mek+8P9vuiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOJAAKCRCLPIo+Aiko
 1UUAB/4pddZhSYKMlXSRsKMrIKQzTOk/1G8YI9sVWQeh83kYdEjuThrCQq1khOQOr9QXmF4lQpE
 cCxKf5DkQTv1TvXBCwO2c0AwAreJgNlXy4jDXKSDvMfVSBOPm+CU9/GiQ9vL5sO1FFSmM0jketf
 jdHk5Ok/u/Kk8KZEDcYtaWLLSoLGqRl6VS6OgCn2xTtIZ64bbAMA7nMelz0HfM8+5XwB/w7Mlcz
 G9tRrRLru4LlBCquOGyw0mGwDShyLwsAfN2o6Uj/bftjKANp/TqBxpwRJjEKn7yN9PvewQli774
 6x1C9bc0F7XdhcIN3HTEPPx2tP2z3DYBqkabjuWK1f02pUBT
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX4EFeoYLUO6YU
 R0iTYRLTA4ta4jmN2Td5ASjaWq/ND6zciH2m1CkP9tB6vKKWltzkmovTa/QM6HEJsgeoAyBfUtK
 oo8lvOOcUHryp2nPJRupSFXhRzgCPBt2XwBv/NMbNsc8aBjftHAVgrqMgkyirU7ggOGRRF8miV0
 2WE3bT7Jb1LtMqZShylz29TCrHxwRQSjB+bidZuzU6piuQsrgHV5jm3O6N7PQYUgUlyFQlvKAWZ
 NTaTyQcwZFyuMvSTeMdVEvEowcNAX5evyNB8wZ9WH2NH+R52Gpt4XIbd5Qjq9gL3UMXmi0oSvZ2
 mPECWusOVgv+wIAknKMvpOif04KKiR+GWalg9bdizyQVGCZNYYQ3+1NeGsu9Hop8vpJ59L3t/HV
 m3VhB9Hzx9qllqTEX+CUBjC6XSfuEbS5ATVv8xWZfYB9nDOGusx2uAMjMlS5G9dXHBDme5XyBdV
 RdnOdnPwsMT552VEqsA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX/deLEl/0f3WT
 MgUi9vTRTj5ABmhu5uieEdKf+Hi+VtmpWkhajSOaG6t3yh2X7+Ck7hZ7PDDnD8cUL9mTBjtEcMZ
 GtddiDRjcX3QZ8C0ZVKPrgZVFk7wdWE=
X-Proofpoint-ORIG-GUID: ZKY6pzivJl2_dFwk21A1GLB8f4O14ak_
X-Authority-Analysis: v=2.4 cv=MKT1C8Zl c=1 sm=1 tr=0 ts=6b24ce49 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=hhbnuJnC_PK6PaU8kYYA:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-GUID: ZKY6pzivJl2_dFwk21A1GLB8f4O14ak_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0 spamscore=0
 clxscore=1015 suspectscore=0 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_221018_175770_B4341DC9 
X-CRM114-Status: GOOD (  15.45  )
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The USB3 port of the dragonboard drives the onboard TUSB8040A hub with
the AX88179 GbE controller and the PL2775 USB-SATA bridge behind it,
but the controller is disabled and nothing describes the devices, so
their reset lines float and their supplies are unmanaged.

Enable the DWC3 controller in host mode together with both of its
PHYs, powered from the PM8941 L6 and L24 rails, and describe the
onboard chain as device nodes under the controller: the TUSB8040A hub
pair (with the EEPROM-programmed 0451:8041/0451:8043 IDs this board
reports), the AX88179 on the DN2 port and the PL2775 on the DN0 port,
each with its PM8941 reset GPIO, all powered from the always-on 3.3V
carrier board rail, modeled as a fixed regulator. Both devices are
SuperSpeed ones, so they are placed under the SuperSpeed half of the
hub, where they enumerate. The remaining DN1 and DN3 ports go to the
two Type-A receptacles of the USB3.0/RJ45 combo connector, describe
them, so that the USB core does not treat them as unused.

The USB PHYs are the only users of L6 and L24, let them set the load on
these rails. Configure the PMIC reset GPIOs the way the vendor kernel
does (push-pull from VPH, medium strength) instead of relying on their
bootloader state. The PM8941 GPIOs cannot be supplied from a 3.3V rail
and a 1.8V level does not reach the high input threshold of the 3.3V
reset inputs, so VPH is the only usable supply here. The pinctrl state
sits in the controller node, as the hub reset line is shared by both
halves of the hub, which would otherwise claim it twice.

The SuperSpeed PHY is required even for the hub's USB 2.0 half to
respond: with the SS PHY left uninitialized the hub connects but never
answers enumeration at any speed.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts | 172 +++++++++++++++++++++
 1 file changed, 172 insertions(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
index d3ae6c6a6f83..96d8f7eb6e86 100644
--- a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
+++ b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
@@ -23,6 +23,56 @@ chosen {
 		stdout-path = "serial0:115200n8";
 	};
 
+	connector-0 {
+		compatible = "usb-a-connector";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				usb3_p1_con_hs: endpoint {
+					remote-endpoint = <&hub_2_0_port2>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				usb3_p1_con_ss: endpoint {
+					remote-endpoint = <&hub_3_0_port2>;
+				};
+			};
+		};
+	};
+
+	connector-1 {
+		compatible = "usb-a-connector";
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@0 {
+				reg = <0>;
+
+				usb3_p2_con_hs: endpoint {
+					remote-endpoint = <&hub_2_0_port4>;
+				};
+			};
+
+			port@1 {
+				reg = <1>;
+
+				usb3_p2_con_ss: endpoint {
+					remote-endpoint = <&hub_3_0_port4>;
+				};
+			};
+		};
+	};
+
 	gpio-keys {
 		compatible = "gpio-keys";
 		autorepeat;
@@ -50,6 +100,15 @@ mpss_region: mpss@ac00000 {
 		};
 	};
 
+	pwr_c_3p3: regulator-pwr-c-3p3 {
+		compatible = "regulator-fixed";
+		regulator-name = "pwr_c_3p3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
 	vreg_boost: vreg-boost {
 		compatible = "regulator-fixed";
 
@@ -158,6 +217,15 @@ msm_keys_default: pm8941-gpio-keys-state {
 		qcom,drive-strength = <PMIC_GPIO_STRENGTH_NO>;
 		power-source = <PM8941_GPIO_S3>; /* 1.8V */
 	};
+
+	usb3_dev_reset_default: usb3-dev-reset-state {
+		pins = "gpio6", "gpio9", "gpio10";
+		function = "normal";
+		drive-push-pull;
+		bias-disable;
+		qcom,drive-strength = <PMIC_GPIO_STRENGTH_MED>;
+		power-source = <PM8941_GPIO_VPH>;
+	};
 };
 
 &pm8941_lpg {
@@ -288,6 +356,7 @@ pm8941_l5: l5 {
 		pm8941_l6: l6 {
 			regulator-min-microvolt = <1800000>;
 			regulator-max-microvolt = <1800000>;
+			regulator-allow-set-load;
 			regulator-boot-on;
 		};
 
@@ -389,6 +458,7 @@ pm8941_l23: l23 {
 		pm8941_l24: l24 {
 			regulator-min-microvolt = <3075000>;
 			regulator-max-microvolt = <3075000>;
+			regulator-allow-set-load;
 			regulator-boot-on;
 		};
 	};
@@ -477,3 +547,105 @@ &usb_hs2_phy {
 	extcon = <&smbb>;
 	qcom,init-seq = /bits/ 8 <0x1 0x63>;
 };
+
+&usb3 {
+	dr_mode = "host";
+
+	pinctrl-0 = <&usb3_dev_reset_default>;
+	pinctrl-names = "default";
+
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	status = "okay";
+
+	/* TI TUSB8040A four port hub */
+	hub_2_0: hub@1 {
+		compatible = "usb451,8043";
+		reg = <1>;
+		peer-hub = <&hub_3_0>;
+		reset-gpios = <&pm8941_gpios 6 GPIO_ACTIVE_LOW>;
+		vdd-supply = <&pwr_c_3p3>;
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@2 {
+				reg = <2>;
+
+				hub_2_0_port2: endpoint {
+					remote-endpoint = <&usb3_p1_con_hs>;
+				};
+			};
+
+			port@4 {
+				reg = <4>;
+
+				hub_2_0_port4: endpoint {
+					remote-endpoint = <&usb3_p2_con_hs>;
+				};
+			};
+		};
+	};
+
+	hub_3_0: hub@2 {
+		compatible = "usb451,8041";
+		reg = <2>;
+		peer-hub = <&hub_2_0>;
+		reset-gpios = <&pm8941_gpios 6 GPIO_ACTIVE_LOW>;
+		vdd-supply = <&pwr_c_3p3>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		/* Prolific PL2775 USB-SATA bridge on the DN0 port */
+		device@1 {
+			compatible = "usb67b,2775";
+			reg = <1>;
+			reset-gpios = <&pm8941_gpios 10 GPIO_ACTIVE_LOW>;
+			vdd-supply = <&pwr_c_3p3>;
+		};
+
+		/* ASIX AX88179 USB-GbE controller on the DN2 port */
+		ethernet@3 {
+			compatible = "usbb95,1790";
+			reg = <3>;
+			reset-gpios = <&pm8941_gpios 9 GPIO_ACTIVE_LOW>;
+			vdd-supply = <&pwr_c_3p3>;
+		};
+
+		ports {
+			#address-cells = <1>;
+			#size-cells = <0>;
+
+			port@2 {
+				reg = <2>;
+
+				hub_3_0_port2: endpoint {
+					remote-endpoint = <&usb3_p1_con_ss>;
+				};
+			};
+
+			port@4 {
+				reg = <4>;
+
+				hub_3_0_port4: endpoint {
+					remote-endpoint = <&usb3_p2_con_ss>;
+				};
+			};
+		};
+	};
+};
+
+&usb3_hs_phy {
+	vdda1p8-supply = <&pm8941_l6>;
+	vdda3p3-supply = <&pm8941_l24>;
+
+	status = "okay";
+};
+
+&usb3_ss_phy {
+	vdda1p8-supply = <&pm8941_l6>;
+
+	status = "okay";
+};

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
