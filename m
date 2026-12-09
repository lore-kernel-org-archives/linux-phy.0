Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 298DF606A681
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 11:44:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RlV29ogs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSOU2S3d;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b0J186iX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9HlY7REcz4bb+mjLrdVtmqvMxHrqIQn2aT/pXrmL6XI=; b=RlV29ogsB0fX5AXtiKMP9UvYGL
	BmfaHHrWKAvo9gzZ5iBdpqIXOZc414RMjFMe1JsgH38xdQ8wj/6SvSF+79D2ByynXe7nm2Gn0DAC6
	bK6iCrXyYp2Azb1imiEToU3Rv6NwhM47ZxWFZYh9bNpsv1cgoOmdyrXADiechPKpGUyd2S8LN+MS/
	loyqN1g7R/Ocbyqt50XBhy1Vr+FimXSAjyFFYCt0YQO46OVK3yKaXk287PO+bMuwUY+dfYU/QmwfB
	iWyJdLsdi17ExljAlIiMN9u0xVBViMl8jsmWOGTL3FxSUJM7i58L1NCvyGEPkI7yy4Ho5cqxzs1w4
	P2y8b1fw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbG67-0000000Btq5-3pLJ;
	Wed, 09 Dec 2026 11:44:35 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbG64-0000000Btoo-11L9
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 11:44:34 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASkOo2234394
	for <linux-phy@lists.infradead.org>; Wed, 9 Dec 2026 11:44:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=5Cf4lHaWNntX360hNAs6KZ
	SSYgQOabBor98NVGgUBpg=; b=MSOU2S3dcu0plHzPSrJ8v1S/5WwxGvFOAmnZtJ
	hQdfYk3e+nPUn4Yy5p+37R9GmY5SlZYv93Hem+TH77jDC8Qs7mdTSGHWMIv3IrW2
	LH8CroSXMHdfFl7nyYNXTGgw9qRSxs4cj1r+L6UyIIuNM90aTh4C8zg7BuvSazVL
	AID266H6+7hMOLZNyftr9aJNdIxq6PEOOR75KD9WJMSm6dSXKrmo3jjtENCJ+0dk
	WGDw0yop6howcbAgP2a1cXciWQiiBVa8DhSVKgEMXCAHQ6yKIp1foKQ/BhURCQF0
	yXG7PwNrlEQfv0vBsoVu3wcdFs8Eg6GlWq1/WStJwQ2wMMXw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jewtcj194-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 11:44:31 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99ebf2756e9so113598241.3
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 03:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796816670; x=1797421470; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5Cf4lHaWNntX360hNAs6KZSSYgQOabBor98NVGgUBpg=;
        b=b0J186iXI3hYSoiNScZTMncJE7LaGGv+Op67WV3M1XJYenXbWhI7vyJ/BxPZmsWqgi
         jottIGRSrJXFc0E+Dn7Yna5isjjkba0KzHAkwAhTS/DcMNe5DW/5CAyfW2Xq20+Cf+K6
         zMG1iHWiozhhVCWaVfI65utnSM+lWF9rDHSU5nMnkSaHQYrvMBEkuMi7ZHzXw36eRyse
         fFLdsc27gSZMYgnK75U3Imbq7EobfHc70bozGJuGAttm6TidpDubNGskzKkkV1KIc9F4
         Xz75AVcm/dXxK3Le07mhbxFBSM07UwecwZg6OlKZWIW0SfwjTNh2aNyso+PhQbQh3JRp
         QNsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816670; x=1797421470;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5Cf4lHaWNntX360hNAs6KZSSYgQOabBor98NVGgUBpg=;
        b=b5fOH0RJjlzMKFhkmobbFbgZTvA1sjvoYuiG488hXRVTP8hyF2gdiTmC1b45p0Jg/I
         QQDCU1q17UXPzpSXX+NoGnvKGQVVP0cBnuWlFax8VvepVlGG8P3T0evkuhIFwBp978qm
         aOyJEwmfdChVUp3QfhziU4GekMZe8vtULZitOpwEH20N5laMfoPtH8jRMFDRgD50APUq
         Rw0r7OuBKoNyrsrRTW7LgKFEL0IwcSefuaY+Q0fo9qh7JmRwcnjyOBHXQg4L00taqTR0
         Z4LiZyvdO4o1qZl6gSJKw3aHwDGY7N+gC3ps4kJxgVtD8HVrM+YcZGW+2o/y7wXNUamb
         mfig==
X-Forwarded-Encrypted: i=1; AL+hErGEke4v5DCoBe9lnSuN6zuXl0cOvA5jRQkb8j6Xv6TxJUC3WzhjPJZdtPJGMzifkFiqdMBUIZpRuoU=@lists.infradead.org
X-Gm-Message-State: AB4q+uFBwi/pNIOXOZD8v9/f/M5R8eGWI4lagD/pBln5IQsQuykPmwBV
	8BW3fJlhLgRXB6DLwhmImAsh7JtTTyn+a2xG+GohtiLvByVYR+07WQ03ZvCyPb4uXUdMURYqaxs
	w22V98lQeuCMQNLWyVGC+u8wp1o3TUVxOTJsb4FJBSe44eg2MT5ZSVXV8oZ1FBFqBv3Yu
X-Gm-Gg: AZFdTZeOpVj2fUpV9FMJcCOgk8kCeEVUzXjGuZk0tXkVvrlIvmdSQm9C6Ofw5hPLgP2
	mbcWuXouARZ+fpBVIWOYXki0VZTf2lALpfjF/KHEII0UZV0t8zAIQWy5EpJ77UEYqxLmoaoONSE
	aU3af6lQ4jCzqRCPflUKGDd1PGO0RwBA4TTMjfDN9SFx3DcahdJTJ+PUtw10EwM3vMVC08Fi6t0
	OM1iXo9+F6/JkZuGir7ecFfS136+AT89CgQtDrk5+eITlnuDHy4vzBVNam86ok+rx0WCgIN2j8M
	9MqU5wRI0WOls1uQMKr9c3QIksGI86zXAn9GfPx8PKQ8K93tyqazEVXFva05RdalBQ/Q+uqDUD4
	viFYUkMzEiEUVt01hWIBf4OKT6YB+QGRd2gUUsp03V6dFyJZe/2gCs/Y=
X-Received: by 2002:a05:6102:a255:b0:7d0:57e3:d495 with SMTP id ada2fe7eead31-7db48ada915mr617719137.3.1796816670293;
        Wed, 09 Dec 2026 03:44:30 -0800 (PST)
X-Received: by 2002:a05:6102:a255:b0:7d0:57e3:d495 with SMTP id ada2fe7eead31-7db48ada915mr617715137.3.1796816669666;
        Wed, 09 Dec 2026 03:44:29 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa84fsm5721920f8f.45.2026.12.09.03.44.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:44:28 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH 0/3] phy: qcom: qmp-combo: Fix orientation and mode changes
 with DP in use
Date: Wed, 09 Dec 2026 13:44:19 +0200
Message-Id: <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-0-b2df06ac46f1@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2NSw7CMAwFr1J5jaXGQKVwFcSiNIZ4kThNIj6qe
 ncsVk+zeDMbNK7CDS7DBpVf0kSzgTsMsMQ5PxklGAONNDkaPZb4xXXRhGsqaHtXVDPkPne7YtL
 A+JYeMRR0Rzr7k/PkJwYzlsoP+fxr19u+/wChIBvNfQAAAA==
X-Change-ID: 20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-13259419296e
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Bjorn Andersson <quic_bjorande@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3843;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=hifKQWfK4kozDH1w/FMDJxIJzzARhJ9EfZsTuXKG0l4=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGT8XUP1y0sG5xxYjZ3y26dsKvI2ydEhqp3e13
 E/pgw3J8SGJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxk/FwAKCRAbX0TJAJUV
 VprND/936003wNcltVYvSyF5dw87Hw7+GqbuuDKWE/q8BNtwo8o87qIDBAUUHfFZgj9j4sncW3A
 AcvZRrQw4UJagWffnzsCNrwwCM2a7tCfEheZM14Agq/5jUYbHYv1eTQaTZ4FqjeIiZQv8hw+/PP
 MccFsw1z+8cHpadmIq4r3pQmvjN/Xne3YskZdgufWIUzXa8Q03+a5d3QMaDXHh5li11ODDDdC1F
 aU2sMUvt2YJXvbZEGRWiS+RzvI3tuUtr73jvFvl46xYX/cvYD4fX4VfByYkhxw0aXSVFf79eF0c
 Me/a/KhmBvp+nk7x80uFJQfOcNiHLLJqfjmata3nGlZvp5pax8AB+qpLcM8o/O4Nwf09blkxBfe
 gAToxW6wUM69JgBqLyY260hULbb6OqmIOEBdj+Mfz/ihwfkJA66dv+kvlUuWrCjxm90ksCENkFs
 N2K4uP2OUuin/5ts5iiQzwyJ6i5DYuXBsh3LC611qG/LKjBQsOTNuQDjBcTag3fGbT5lZpYYIA1
 sUf587zZzLpJZXuOpYf6FxzVww/VdHTaP3ZUBi2iIJRuPzsIwoJZvHByG2ljaOANYoEazkVuH2Q
 kAwujTDv2x1FvUsfumb8X2iGVAyifvu6Xr3/u3Kmx8BKpgmQfmDcltEDEmaG+7JWUYPrAi4vD2K
 jF5oQfPOQ6z+pZQ==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-ORIG-GUID: ah6AVdEEJoQWQRIVGei60Ihnqf6Hgslp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfX0hQSZCwCk0xD
 vNw0XjFiXeVP3Gd3wFqOp+PsH+6Dlj+67UbHx2odeA3hH7ll1zTYYOEDB+gLBRKRoRPMDGEdVAg
 QMJDJn+rHLLGjeCv1CjgmBm1pCBteB0=
X-Proofpoint-GUID: ah6AVdEEJoQWQRIVGei60Ihnqf6Hgslp
X-Authority-Analysis: v=2.4 cv=XLal2ghE c=1 sm=1 tr=0 ts=6b193f1f cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=LHAcOd95Bph-h5_C354A:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfXxAW+IgoBYjRf
 zlOCVEEuxNS3sKHXou0fURZE9r/qIOvedchGT31t/fDZRi5MrpIpvvkKPJTSIHLdrWRIlqdEjbw
 QRGO8rUtrt9CzeDcKS0AniYdcBi0vusmrT9SguPGGPZo8xh01l3T0oSx+Jpel2bWIJua0an8mER
 p3v93UoWOUPPKa0kHVtn/9gKSH64xSISw0F9xAbeYXxZNeBAiinDn7dsoQk639Wdvjn/4uXXiq3
 yZns4lnXUzWW2VP1k1cRalF5e7fqye5MVLDUouARqF8PXEFtHwOjCV1EP5LxPesZ9zmCTwZGh4M
 jLDMAI0gN8XbXb//qm0FsDwG23JvX6QTXpB18zzP/OX/mCG2BPuGtZmjXdRypGP6T/prCEoMB9L
 QuaYnoLdxFn+nJJoUukEHZz2IyNlt5Nh7tMZeNhR0u3od3G59zJxljeBc4nRMPnvTILIsGqQOtE
 LXWpioWSo/qkuiAz2wg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0
 malwarescore=0 phishscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090043
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_034432_404143_9A7DEB87 
X-CRM114-Status: GOOD (  18.75  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Unplugging a USB-C DP monitor and plugging it back in the other way
around, before the compositor has disabled the output, goes wrong in the
QMP combo PHY in three ways:

 - an orientation change powers the USB PCS back on even in DP-only
   mode, where it cannot come up (patch 1);
 - an orientation change resets the whole PHY under a DP link that is
   still running (patch 2);
 - a mode switch requested while the DP PHY is powered on is dropped
   instead of being applied later (patch 3).

Patch 2 was seen on the Lenovo ThinkPad T14s Gen 7 (Glymur). When a
USB-C DP monitor is unplugged, the DP link and PHY stay powered on until
the compositor reacts to the hotplug event and commits a modeset that
disables the output. That takes a few seconds with GNOME Shell,
measured at 3.2 to 3.7 seconds there. Plugging the monitor back in the
other way around within that time resets the machine.

With patch 2 alone the machine no longer resets, but a monitor that is
plugged back in flipped within that time stays black until the output is
disabled, as the new orientation is only applied once the DP PHY is
powered off. That part is dealt with on the DP controller side, by a
separate series for drm/msm/dp ("drm/msm/dp: Fix unplugging and
replugging a USB-C DP sink with the output enabled"). The two do not
depend on each other to apply or build.

Patches 1 and 3 come from the Dell XPS 13 9345 (X1E80100), where the
same unplug and flipped replug of a DP monitor ended with

  qcom-qmp-combo-phy fda000.phy: phy initialization timed-out

and no picture. That the PHY was in DP-only mode at that point is
inferred from the monitor having no USB function; it was not read back
from the PHY.

That failing USB power on also ends in "already disabled" and "already
unprepared" warnings for the pipe clock. Those are fixed by a separate
patch ("phy: qcom: qmp-combo: Don't disable the pipe clock on USB power
on failure"). It applies independently of this series.

Testing:

 - XPS 13 9345, an earlier version of the three patches together with
   the DP series, on a v7.4-rc6 based tree: several dozen unplug and
   replug cycles of a DP monitor with alternating orientations. The
   monitor came back every time and the timeout above was not seen
   again.
 - XPS 13 9345, this version together with the DP series and the pipe
   clock fix, on a v7.4-rc6 based tree: 9 unplug and replug cycles of a
   DP monitor, most of them with the orientation changed and one of them
   after the compositor had already disabled the output. The monitor
   came back every time, with no timeout and no clock warnings. Nothing
   USB4 was connected, so dropping the pending changes in USB4 mode has
   not been exercised.
 - T14s Gen 7: patch 2 in its earlier form, with the sequence open-coded
   rather than on top of patch 1, together with the DP series, on a
   v7.4-rc6 based tree carrying the pending Glymur patches: dozens of
   quick unplug and replug cycles with alternating orientations, picture
   every time and no reset. Patches 1 and 3 have not been run there.
 - On top of linux-phy/next the series is build tested only.

Prepared with help from an LLM-based assistant.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
Abel Vesa (3):
      phy: qcom: qmp-combo: Keep the PHY mode when changing the orientation
      phy: qcom: qmp-combo: Defer orientation changes while DP is powered on
      phy: qcom: qmp-combo: Defer mode switches while DP is powered on

 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 97 ++++++++++++++++++++++++++-----
 1 file changed, 82 insertions(+), 15 deletions(-)
---
base-commit: 495f98f8dc61da7c5d9ad11ac7d07ee2cd2154cc
change-id: 20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-13259419296e

Best regards,
-- 

Abel


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
