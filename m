Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6D7C606A327
	for <linux-phy@archiver.kernel.org>; Mon, 14 Dec 2026 15:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rf9m38oW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PoOgW8uM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aZF+Utct
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=v8ov4O5BIujDyIMWpFToglRqvcPOqczecuzRaUbHLFM=; b=Rf9m38oWSSErUTFSwHXQNFt7N2
	9T42qVzyPbUrcTYMGxigzD0Y45pPneVvAmu608rpZbODMeZhg8Rx6FYfN7pdPKJxDvf9d35KT69/0
	6/LnjWpS0YvzDE+2Pd82CUExpSH2qzF5gMJN6wlx2GE+8MeLbLpKfL7UBeFwTSVYShOBdr/j1jpVQ
	tjRnccxCvkNehBW1ubotwRplNwlM6DJvVOSnkRygYziehSH1UAnb2JF8SZhb8FGbE/SUsbMceFjk8
	mmoaFPTlM+JaefJNshloxf/lQI/OGbrSwgqXy1vRdn+zJsrRBh+YH+Pp7AU4To4oJaar6PF/vHq1i
	wVlAetag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8Dw-000000086DX-0vFX;
	Mon, 14 Dec 2026 15:44:24 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8Dt-000000086Cm-3J9X
	for linux-phy@lists.infradead.org;
	Mon, 14 Dec 2026 15:44:22 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDkGBH063443
	for <linux-phy@lists.infradead.org>; Mon, 14 Dec 2026 15:44:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=0pDHmEXYjgmORp1+CmHYXY
	zV8AsGOg+Rf77pUiwJPO4=; b=PoOgW8uM9Jdw0uXeDF+DjTZRrxr414vWSS4vIg
	mtlN1MlNtXbUCDcnPNs2eQjP4mcqplRV+q5xFnZQ8K1V73V7GgYNdbdSSUPH+zDY
	13HYjJ5qHSzN0+V6NwZivSA/Vqgp1Z8IHUtDw8m+E01XJ4g5LqF6OzogrmCLmtTh
	p0KQYbPxPn1jVa0kLUiy+bqcp8Ev9XoyLxhLDeTJn9Bo91xyPXrvkrXP7zNOJDIN
	+VaBhFSdhJ0SulzOTJT59ZKYKubA2+e2fEAGGshC9RKVmWFGiMf1ZHih4Y3W4gVE
	5BkxpJkmtK/OvJZJgJWp1hP4fpiOQ0BJjWcgWl2aANjx8U/w==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegch7y1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 14 Dec 2026 15:44:20 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-923c287b30eso67544196d6.1
        for <linux-phy@lists.infradead.org>; Mon, 14 Dec 2026 07:44:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797263059; x=1797867859; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0pDHmEXYjgmORp1+CmHYXYzV8AsGOg+Rf77pUiwJPO4=;
        b=aZF+Utctf7hSWr2gC5KT2A/Nb55JwNlfRP5UyOq/pNm4G+NxzsK3ahT5hqnLsa64Cj
         h3YR/IojaWd/ifJRx5pMOy3UvloXolek+2l/B/OCwzkNMdd6c4rFDtBapAr0uk/aWjty
         mabf3AoWRdbQYNjULjo44V2NgOG0tDUmPc4H6cYAxflemIqDUq5Cah2uVzKLGrNbuMf7
         VPkzFwGfQbsTRO3eA3+Re8mJs0X8ibtFU7p+MVjr+szGJGh+FxYmnoN5aTqup3eAuyyW
         cco4ZZfD71yAdzOOH6gSq/9RbIilzifY9PWw5X1GcrrS/sbdrHGpERQkq68InT76Uv6G
         NwkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263059; x=1797867859;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0pDHmEXYjgmORp1+CmHYXYzV8AsGOg+Rf77pUiwJPO4=;
        b=Ck6wxhfxKe9/OUd5kHoZTAzQMGjM/SQ1qvT2V9ULK0tTY9ssKKA7trUMm8WlaNsNuj
         OEmwVHxO+f7UZnb6YGFRaINvRvKbv31cVMLk/eqamkD84hIyCayjXRe//oSmRfvt6SHT
         n6s2IEsA6lzDElniv48fKm5b/WosEfcLsjSiTHcFPqnlIpTynkQ1X9BK8MdrmCZrDsHw
         Zj9sS2W5IU7AzvsZJwPioraHJGujMtLEVjW7BWcgeymQZvzJ8GzKDzHKvpLmv0kPTcep
         zLEcilp/7/9VFKwT/5dQUpZp3oRnRIMRFymuG9op7WjZq8CVUPCzGme3zp5DyUTcTfxn
         351w==
X-Forwarded-Encrypted: i=1; AL+hErGiUuqWPty/NSzbtSKN6EwG1MdhQ3UyQqdpAGYgSYgw8m8n9/6DBI27ffl1XMkT0jyf9nhz5RdZS+c=@lists.infradead.org
X-Gm-Message-State: APuU4Z/u9Amuh1lOBkTJqXU8QvQQYfUZstqxnwH+XdV3LS1rpaPLvsiR
	fLP287jdLRW02W+3a7YDkIHv2/CvmxP8uzHgz/PgyqSHBGQjRNMRFLexa8V7oyuEdrZCNgLPbm3
	25KvAyMLLY1pLTgIQCX/ZnR2ZRIVrOfEwNie7W8q4Imy1ccO+btzQyGHJAR0gAht118tk
X-Gm-Gg: AZFdTZccCOicX3J7KFICeMYKBbQRdsPMB0Ilf8jFP5BQW6ZJCJVhVFCqMEgtDnT7ffn
	gdV7ILOYC/tiGL1mPOXdIisvyVfYRKp1X+xlprlGK6xX6C1M8Aev8l38Sgtp1drsdLWWdsRb0gY
	UqGmNprSG/QT46EbuIQvUCo1HraDiyzs5sgkjctXwABfwL7RHFz7WEjSeU4w5WTHO3fx/vn4Fyd
	iw54g7a68CoMk4sioxnX6MLFhJE0uXFkesS3mF664LEZNyLBpQr8JK7jGaNudRhzN/pZV7CcqBw
	tNjt0lQPRA0ZcJkTzfOpH2C6upYLz8yV6DCOkiznP58oNJwBmr44hsfgz32IdQet0qCL85IOqi4
	Slcc7px+rYDEAgXj7rDVaUcuAe/i4Sj1xH9Iv1R0Sipop9MRW/IEib14L9Wm8nCUdwzZlpZtYdo
	8Gn10iSgmd9WV1fkh+kZ6ib7y2hk1FO+GUXsM65JIG3W/D7jfv4MvfXsHKhX2ChnLbwf8+x+m4t
	w==
X-Received: by 2002:ac8:5f4d:0:b0:55f:e8fc:6fff with SMTP id d75a77b69052e-55fe8fc7228mr84452541cf.39.1797263059094;
        Mon, 14 Dec 2026 07:44:19 -0800 (PST)
X-Received: by 2002:ac8:5f4d:0:b0:55f:e8fc:6fff with SMTP id d75a77b69052e-55fe8fc7228mr84452181cf.39.1797263058670;
        Mon, 14 Dec 2026 07:44:18 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ee8bsm7862175e9.1.2026.12.14.07.44.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:44:17 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 0/2] dt-bindings: phy: document the USB PHYs on Qualcomm
 Seca
Date: Mon, 14 Dec 2026 16:44:13 +0100
Message-Id: <20261214-seca-usb-phy-v1-0-a99213b370b0@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAM0OIGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MT3eLU5ETd0uIk3YKMSl0TY3MTI5PUtETDNAsloJaCotS0zAqwcdG
 xtbUArvgfdl4AAAA=
X-Change-ID: 20261214-seca-usb-phy-437424efa1f8
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=836;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=E4iiB88QoAySIZTyMFAaoBfCGvlJin6iC6iasyffD6Y=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIA7QFTVSgx3Oetf7VZKj0VLixPtq96LhFOPSx
 ZS3U+pPCsaJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayAO0AAKCRAFnS7L/zaE
 w/pwD/4ntOBDsuV81iwJeu2tyO1Eeah62eHwdpjmkH7xlhoJ+5jIZx1IYCoPZRtqfY4ROAmja4e
 dizQaHn59s2YztXOP7ZkBo0Xatzdjz5YE4I+Fo4l8AR3/WzQAmrityXqFyNPDfhd7mUMwBU8t5P
 Ow+d15idfugUpIQnexCrZELD4wl/KIEDgz/dr1aNGY4Hx/YpyG74d0awnlLuvfx3SGMhYjAf5TE
 eYhBScr/TndFY0AsGTHUorke3G9AqXiFl+kme63PSf12FjXxWASyfguDmGXkaBz7lrTTbmlVZEP
 unHfdPmj2G6J2rJoZ0OV80i+5O4+dzlmARKQNFZZYvVl6EbFtcuAOYFA7tPrFAEFi1XzHThQmHS
 jV+0wS9DT0mzn4RGc7yDt5cMOX93wri2LuJcSHL5AT6euxsmZoh+PKJW6c/IVKEvSdYORTQFHCL
 F+6TJN6/XPF1+vNtF/zanBbgEoazPBBx4DGzG2K2tvK2RcCoASy9+yCo8y6SBaAb13oqa4Z8/Bu
 LJTUCun1BK9sl9chkAicmZVKo4uF8o2ompkNcRPfLcMigB7x/vnEbW39i5qy78jcMBIegXQSjg8
 6IP4QpYEDvSzIQueIF1qpSMOxM5YqS4l0WjT1Glgck/DMDR6oqqNNpDMCh5SWG8jsQ21Pf6ofB4
 5bPloB72MXupL0g==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: KfjbEBpfzPEZJ-MLsPUOTEx6WZYdAyhA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfXxr4+dtLGWxJz
 4g4XjfgYKVtPMeTdVwyh9eXg8sSjihd1Hv/LnDJX0Mn6O5QQnKS9AmbRjYjkDwEpT8m9tEQsk6Y
 /Ep+ELRyWgQl5fRGBVWMjOvi9sU6oqwCxca5IkoXLCwJgzswkp6/qGHMCu/4USc4PA0Op/eCcDj
 uUv+g8gqlr0OG39hxtse4ZRh0KEJ7fIPz94SooDQvDasxvAQ/GXgzmn9bwI9/Ih/0CU7dshPKNX
 JBFsInn2ulqVioDKpSBwMlhGsATpN2N091UiTCNKMUZcrQQIIOLURz3mhCViGuxTFWY1R0420cF
 /L9i3Q4PMam3tK5PKh9AEiRpcmjZqgdz8Uc69wa8/oat8VqR0TvQuPuIfNDwbVVCvfZEolGoE+a
 9jINvNJl8FRqglAAOlh8Cx0ZacqdVmYVaUVCEgbQ+Xn4nIxv2nrQ7vQPC4pVCdsSMfanQmkuIAP
 9+YkBifn997B1M+kp7w==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b200ed4 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=EmnG9ksW2TcYSj2vAuMA:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: KfjbEBpfzPEZJ-MLsPUOTEx6WZYdAyhA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX9OxiWHrbj1if
 c1EltTlpQgCfszNV0U8Mv9hfH/vcmMdbGzS27k/Nb06+IeRkvHObevzyNPJSqhsGWlGAIPOynoC
 UkVroRWX+KAKf6txHhfF0mQ/4EN9Nsg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140062
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_074421_912972_9DE94BAE 
X-CRM114-Status: UNSURE (   8.81  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
slightly less powerful cousin of the Nord SoC.

Document the QMP and eUSB2 PHYs on Qualcomm Seca.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Bartosz Golaszewski (2):
      dt-bindings: phy: qcom,snps-eusb2-phy: document the Seca eUSB2 PHY
      dt-bindings: phy: qcom,sc8280xp-qmp-usb43dp-phy: document the Seca QMP PHY

 .../devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml       | 4 ++++
 Documentation/devicetree/bindings/phy/qcom,snps-eusb2-phy.yaml       | 5 ++++-
 2 files changed, 8 insertions(+), 1 deletion(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261214-seca-usb-phy-437424efa1f8

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
