Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67E88606A31D
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 00:27:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OtrbRXkY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P/aOAGIU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hjSJb9c/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BgUjTibOhHUiUhao7NYck8WXmSz25Ih1lCQkccysVeg=; b=OtrbRXkYiIDRli95SRnyDEO5ti
	FEw/MGtVrJ1iqQJRUSFHzvfzEXBCgg8EwFN/yfjtcmZ9wWjwZcgol3Ate8GzUHIMpyRFpIseUKM0j
	zPkGYes1kQtbsJFd5uyTzDfCRgmLkfrBpeSqbIHAr/EUBfQmOuIIvhldXeh5+6WBMyuby5E8Y2q4d
	IglNLbhF4aA6nbmidXTwAG6LIAuVv0lkj+mveV+L1cJimbvtMKqn4egfOxxC1rqyjgOwroYcedXmY
	5X/dzitrneKIQVH0us95RpAGWeeSBJJ3TTvpJMVGXzjC8x4NSqPjzkk3yhwYeFe0sWO5uMKzwF0iq
	cWFRV1Tg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcrJ-0000000Bwai-3xP0;
	Wed, 16 Dec 2026 00:27:06 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcrH-0000000BwZh-04MN
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 00:27:04 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG0EiA22760548
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:27:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZHPed4C9y0jY7qBOcsm+e+kjcujK0pyTqz5Lk6y7V7o=; b=P/aOAGIU3zEZYDJd
	R2FwGtBnC1NtzA/8OzXAeXtkazGMuwFXAPWJ3ov6MR3864YgzGpSttPBgtII1dT7
	lw7SVccKz0ELF23ZTVWz/hnEqg11m7ws4yGCOnHcV5locnvqhUkdMX/v1v/YNj3q
	kyoTeqJ8StU17VnhOZguEHdPvUj4A3nABGgGrz5+lQLmRn0p4AD41eWkPEOZAwPR
	0Pig+KQf3tE7zLjnJTXv95wVPfVk9J5vo9eLw3HeQ+MOFOklHJ26wf7GzCHbJ6BF
	ag5Lx1dLzFwL+7eJeOuGVgBTrZHQstOiaSfhOIHF0aXPOgmjpM49+/PdJrqeKrEi
	vZNLfw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f132f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:27:02 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55fc89a25dcso32665051cf.1
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 16:27:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380821; x=1797985621; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZHPed4C9y0jY7qBOcsm+e+kjcujK0pyTqz5Lk6y7V7o=;
        b=hjSJb9c/6bahIM5h/0KZmgoYIet6Id4hY2pNd6JHXftwtYyihR56a8h5v1BAo9ATpb
         0XnSYIhJPRvNmHKPowTUfKKM82x3VLpitNJLi3YNHxGiUGXB+TJlANAZYdx0kHPhNCWr
         fmb5GucaRzLsTBEJ6h+2N3ZRc+OlHwUn2UnuURrCyEWucFSB/aGKnzmpm/SN+e7IY+V9
         +e8143nC9oOsnv4dEC6vYPzrd5WWzXpwIBPrX4jv4LL5nyy3GdaV2Awitjaj0OzChy61
         9HVEWuusfPkPxFpnZ8fYmVPp9Kjb+QhhKHs410QeAj3HI03uCGlyNGGj5QU4a6TqRAJ8
         OJAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380821; x=1797985621;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZHPed4C9y0jY7qBOcsm+e+kjcujK0pyTqz5Lk6y7V7o=;
        b=CbaRPQszFWJaAIps4GWVKdGGNVdYEjefSYmei+8kUnRXQbCOD5BL2KiTcXKBoHfjZ9
         NVrws5HKXOeta7VP2RvJlP9G2anGJ3V5L0ye0AW7G8Qs5V1HtO6e5s7QHO8HDwcrgCaS
         eOIDafRARTTQOZArNWIDB6a/XTR7gGfBUZxS8mFjpiSi0yLjFMXC1w3uG+F9JSAw9IAv
         U9PUIGQKNwKsFxXT3nfQyes2IknQRDJHDpbf2U8untSIXyhYq8oVcQFeA4hgm5WL+PTi
         qPMOKFwwgWb+ILl7H8EwtrXIuMPsZ2GbvoY0VIJaENGj5+RufLDCW6bQmYPOdwsL7t1h
         DEEQ==
X-Forwarded-Encrypted: i=1; AL+hErFxzmR6K080bWvrVjM5kJuXzHNTD5UBNIMLjXE1qy73JOBQbjlMNzaHLkgbJEKSvn0SMY1vo79XwKY=@lists.infradead.org
X-Gm-Message-State: AB4q+uGYSjQyELGtgKVyEatpug/9tvTQYqNi1OqnP7R8I+dXtaMqo/yz
	QKYfokUJSms33uR1nUtX/UlkZjydCVJNCpoDHLWQU+EqxIePhFKZtHJGjV5f828SpjlSGiZw+jM
	qQbr1JUXbhLdvGVgd8QInpvXZxmZ1gwlK3G1eNbx7poBG0z2Tq3rY829DFzlh3IpafcEL
X-Gm-Gg: AZFdTZejVruc9+T6FfkZlG9Ti3fr6jVIQYOOO+rEu1h4tPrnwfb51LjFl7KVNuVs0Vz
	XkKKLuYixvc7DnXQTYLjjlUkWmArCQ3v09V/Bh0s4ehLOORdUvvjY5I+OZFSxjh7LKybPxAY33V
	MlUY5Wg84wSk1Y86+QzwgAfdzPOVTtuG157QvH8s0u7s8FG5XovT3XotdZX1Hl+jcqXfWD4GTAH
	xMPff8yPJOKWeOOYKqfSJiJZuMY0x0Xwn9H3dyWbkKkyimfhzuMCAFAhYm2m9LK/2rOTJZNIbHt
	lQg80O3CeaMjK9cVePKgYZw6whMMT4hi+pxXyJD+6H5SxzdM/eDHnwfifJUlUS7ECpQfHh4pSUs
	aaJllbm6YvejHq7GpOQmmU7qkfmoPvvN/L0yShwz4t0FJt4N5b0Qk15Cj3CN6p9P08HSoiWCNh9
	vkFEWzqds1KpZFjhxtWWy64bDCGCLRF/DzYLX4/4fFzEAR5TpYWQXzlO1Qw0I6VkiHBCdStHff
X-Received: by 2002:a05:622a:1a8f:b0:55e:2ea8:7d9a with SMTP id d75a77b69052e-5603fddd50bmr7238001cf.17.1797380821305;
        Tue, 15 Dec 2026 16:27:01 -0800 (PST)
X-Received: by 2002:a05:622a:1a8f:b0:55e:2ea8:7d9a with SMTP id d75a77b69052e-5603fddd50bmr7237721cf.17.1797380820733;
        Tue, 15 Dec 2026 16:27:00 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:58 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:25 +0200
Subject: [PATCH v3 18/18] ARM: dts: qcom: apq8074-dragonboard: enable the
 USB3 host
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-msm8974-usb3-v3-18-22f424155c58@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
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
        devicetree@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4971;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=2GWC5/RQnQSXRZCW0xkBkL3WIc50vqdRmoK1chHz8z8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdquLWjxQQLJCC5XnPcPKQlon8gUipFNAyYUC
 9fPlVU9ZLWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHargAKCRCLPIo+Aiko
 1Yh8B/4kZrc57ercrWE6ldwOND0YuEbR83PPYvIXvyJ96Sk/hdvIkjAxRJQ/1cKa5O61ejVhUfy
 VoePBOc3mJeRvTyshrfRGkkH9vi9YUXTE3bxJP+UwMlnoNZfFWT0FHyDsPIzrMfrmHiNv7kVRPj
 ++b9G49VYsm/KrpK/jC1C0aFhwdR6yTMThY19Gh5JGUEnSqDQZ+pc2U3R/oPp1AoBmKac1bJgHP
 M8XBgS4c1k65dCS3ZUsvzB6kEPclf5lJMa3iNZTGeTT86dT2KErACbkdyGoqKqZWTWJJTy5ibSP
 0KtjGM4Nitk2kCNXoAUyr2+j/emROM2zGzDb4JRwEC/5oCwJ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: X2ui5Ifad9VjtHwngucmV8Fdqo3L1V7F
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX8eHwa2fY9O/Y
 DZZ4MS7IGEaDuj9MLJsK4lS5aKxmT24D6/Okrfp4yuXvxrxqdoWeoUCnycssPwY43uiaNYgkz/o
 Kc+9aPqlYRZgme7u2cmfeSeuG1DXExi2OeYWYLiotWx8RtfeOaeoC+yyK0ljcmwgP5P36exuxjJ
 anvzwA5AwAJ7XQYmjAcuBfYNEiGWyTp7loEjIG8cIeBMCikEVdaWRXRsooZMPojVPava92b5n7S
 JFT4ZYjyiLWfwHkWkaCetqREtkyF32+YYMGEQG+doqzFhYLvL+BrUwkhdQflHfegZOYfJYUGpes
 WHfWHWFWlcGESdpDwxVrP8m1uzRzHtYCp1DFRjYCbrBg6n6LbK1CWhzymn2fUiFTLyPIpdATXO8
 7vJnmaABcL+uT1pWcFo5kTg0P1KSzVn/zTOfym+KvErXj6KXP1C6RMP8BqWW7isk/IO2sxqa5Sb
 3O8y7UY9KBcurw+s4pg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfXwdo8JV6+Pn2c
 UG2ZfcXtzGhqlv1DbLumT2lv2b+Rqi9UNZkvY/VQq0ASpsFvyqhAkax2BqYm3XfqatAdcWGIR8P
 RGYCcmCbXBC6kTdsUIIsBRBZLwlaMOA=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b21dad6 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=LsSa0ZnYZ5vObuzexS0A:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: X2ui5Ifad9VjtHwngucmV8Fdqo3L1V7F
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_162703_072874_50F18A8A 
X-CRM114-Status: GOOD (  13.93  )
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

The SuperSpeed PHY is required even for the hub's USB 2.0 half to
respond: with the SS PHY left uninitialized the hub connects but never
answers enumeration at any speed.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts | 158 +++++++++++++++++++++
 1 file changed, 158 insertions(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
index d3ae6c6a6f83..d272dbfc85c7 100644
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
 
@@ -477,3 +536,102 @@ &usb_hs2_phy {
 	extcon = <&smbb>;
 	qcom,init-seq = /bits/ 8 <0x1 0x63>;
 };
+
+&usb3 {
+	dr_mode = "host";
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
