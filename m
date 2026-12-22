Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21902606A31A
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 20:08:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zt6cYjBb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lGg9pc8p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Kq40BsQ8aB0G4spYB7IW8J9BgsQkbvyBOJ7FWHAS++U=; b=Zt6cYjBbvvfRlGO1f84rdQUYf/
	VmKuhi3wtTmlzer0+nn6YdirkildeCzv7vA7io5DSaBAQ9pIgUZg5g83zBChJbgV0hjATXzHFPKrX
	RM2S3UYUc7eKjjiTZK7Kt6szt3hh1qMO0xk7MO4xTvL1UyvxOt3tk6hf71oUu0ZJVFgRFbYk2lDXf
	/DBfEqIiGd06kd2TQSvFTUfIZO7dnjt5C4I89zXS+9DfzJuOdk7AWpPFEV1y3FLtVlaoGWEDkh5IH
	1EFOuepyalvS7Nnnfmy3Vxzx0n+TJrsDYFqOFFxx/fqa7kiTiiVpT6nPwQWjADueGeVwW6DjcW0hX
	x27oN4ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6AG-0000000BRiB-3VpG;
	Tue, 22 Dec 2026 20:08:52 +0000
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg6AD-0000000BRfO-14Jj
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 20:08:51 +0000
Received: by mail-ej1-x62a.google.com with SMTP id a640c23a62f3a-c598f0c533fso177527766b.0
        for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 12:08:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797970127; x=1798574927; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4jdVGeBu/xR5Ds3xha2IyuuFgL+u0U1+r/ltA4tbvH8=;
        b=lGg9pc8psHxp/159LplSBR+Vu7fJwHkO43kCttA/h/74o9JSxEU7G3wJjgu4dP8PI5
         r1v/OSn77IJ0N6vw/hSGVIPpJcqB4GjEy0raUpAwkNKgZcMvliILopqRPGGcT6Q22QKQ
         PbBvX4aM2X/FXA9u/tWm2Z0qFl4oSImtw4AW5hrTYn9Ip4vXtga/Eg6uiPfFa3Ufuujp
         l1QlSCQNgflmgTIqldBiVYScY2tF0LBixgjZOL3dRL4c6KzqKekJeO9Ttr9aFlC/8Y4x
         gvoE8fYrxsPh6Fx3SnmreS1jcgIQD91ObjHL7bE1pwUn2hjhcbDJ7NE/j4LBnBZ55RUN
         4pkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970127; x=1798574927;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4jdVGeBu/xR5Ds3xha2IyuuFgL+u0U1+r/ltA4tbvH8=;
        b=pkMx6thc9KiUsozRllzji/K1wo2U9chKiihcGhlapKQWE4n9MC4+usRAtdSu/6sa+c
         srruahPMNwKtP4N3vFbPoPyZvNozEmTu7uC20MoFdjWBwZT2Q61wj6pAyl7MFO+3D6KJ
         VbEHtMHc1xJKTgDtEwYLR83C1BtPMZWHASqh9/8Almj7tZeZu7bB8hD9d5ZHMB2JNJXC
         Zos7Jb4KJsucLjrvHWjUtvJZmXCJh+LjB5My2gygGMCWP+YW1lK+IvvzgNczhgmkD1HW
         0jpBoaRUklmyF8PGf3uKGYq4b1J84oO7ws5RjxxkXaF1Vt4klqgoKrUFK3ijs5sB3P+E
         d4GQ==
X-Forwarded-Encrypted: i=1; AL+hErG2WDkPtFSp/o1wW+kSkPD3RQQYVYcqcNdb82Ca5bnpK8sAYRST0fT68nHSOcZ1/Qk+0FsqQQBhNtI=@lists.infradead.org
X-Gm-Message-State: AB4q+uFee3AX0yVRKhCQ/ChX4b8/e0e+x5RlR2hQWqLOdqlia2klzXVD
	kEkkVnM1O/CPKiJmBc4dJpLhj7309JUu3eSiaFZ4IQ1w96gFQL7rFuD1D2gbO3TD+n8=
X-Gm-Gg: AZFdTZdmyOo9KkrWqa5Uvax1zmeJYj8IXyp9zF3NiKzQpRY5S1ZcPxS4t9Ald3oIxtF
	syzmHPADLWSMqdZCR/c/AUYktgZk/8JjNlosQnMB0aJOFlkqbNkqow615xDwCP8F8dbcO6c0GNc
	I6IqdtM3Ycv7fh1u+HJgj+yJHZuUP6YAP4itO9b+OILf/t+Crh2vOmqfkFFTiqXbR3TdxubJJ0o
	gdHAY2OFRKy1crYZz+snVHSXjmQ9+X+Guro4YhIxOa4WePXmH0wm7/1tnO9cWEZvFDF8g1P517m
	Au+dmYHwnLydbQHBEiHg02u7sSjbFCrMu+adZOBf6esTa9Ku3KB4CdjWU5xnR4O87KGHp1eW2ag
	Djxe+Y6MAn9Fb/lWQnoFkXiPgRbg4L1z5EJdI00cAzvQK/X2vmMzi9E2juXkT3b4i4K8zAKSkA4
	CWkXbwA7ljhNPflfWAUiY3AdwtlLj5m9x9mniaXEb5D8gM6BdId9+B7xoNZCxcwbQShkwkDDGZ/
	X5K0vN7DGd2ni/9BZiffYzqaP8O7+xwk0OzNB3oFP3Wgh6ATKmSpfav4qI3iktYu2+vc3sm44BP
	bvVT91+3gbmw62UthqaMAGmZ1hq598hg3dyJFzVAHepY+bMJwbBucTE79UF4RYj43gJjXtfWQ4S
	/fM2JGyAKR2bIf2/hSLmf/+UsL5nsp0I+42Zrg9U=
X-Received: by 2002:a17:907:3e99:b0:c2e:6a4f:a88b with SMTP id a640c23a62f3a-c59ea4cd657mr225601466b.0.1797970127474;
        Tue, 22 Dec 2026 12:08:47 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632b6bsm273808266b.51.2026.12.22.12.08.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:08:47 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH 0/4] phy: phy-google-usb: fix module ownership and runtime
 PM lifecycle
Date: Tue, 22 Dec 2026 20:08:42 +0000
Message-Id: <20261222-lga-usbphy-rpm-v1-0-e94f1ea817d5@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAMrYKmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMj3Zz0RN3S4qSCjErdooJcXXNLI9OUVEsjC4NEcyWgpoKi1LTMCrC
 B0bEQfnFpUlZqcgnIFKXaWgCloDzUcgAAAA==
X-Change-ID: 20261222-lga-usbphy-rpm-7925de9280a7
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, RD Babiera <rdbabiera@google.com>, 
 Neill Kapron <nkapron@google.com>, Naveen Kumar <mnkumar@google.com>, 
 Joy Chakraborty <joychakr@google.com>, Roy Luo <royluo@google.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-kernel@lists.infradead.org, google-soc@lists.linux.dev, 
 linux-phy@lists.infradead.org, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_120849_323501_BC35336B 
X-CRM114-Status: UNSURE (   4.84  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgpUaGlzIHNlcmllcyBmaXhlcyBmb3VyIGxpZmVjeWNsZSBidWdzIGluIHRoZSBHb29nbGUg
VGVuc29yIFVTQiBQSFkKZHJpdmVyOgoKLSBVQUYgb24gbW9kdWxlIHVubG9hZAotIFVBRiBvbiBQ
SFkgcHJvYmUtZmFpbHVyZQotIGVuc3VyZSBQSFkgcnVudGltZSBQTSB3b3JrcyByZWdhcmRsZXNz
IG9mIGZ3X2Rldmxpbmsgc2V0dGluZ3MsCiAgcnVudGltZSBQTSBzdGF0dXMgbWF0Y2hlcyB0aGUg
cG93ZXJlZC1vbiBQTSBkb21haW4gZnJvbSBwcm9iZSBhdHRhY2gsCiAgYW5kIGNsb2NrcyBhbmQg
cmVzZXRzIGFyZSByZWxlYXNlZCBvbmx5IGFmdGVyIGRldnJlcyBkZXN0cm95cyB0aGUKICBjaGls
ZCBQSFlzCi0gZW5zdXJlIGdwaHktPmRldiBjYW5ub3QgcnVudGltZS1zdXNwZW5kIHdoaWxlIHRo
ZSBQSFlzIHJlbWFpbgogIGluaXRpYWxpemVkCgpDaGVlcnMsCkFuZHJlJwoKU2lnbmVkLW9mZi1i
eTogQW5kcsOpIERyYXN6aWsgPGFuZHJlLmRyYXN6aWtAbGluYXJvLm9yZz4KLS0tCkFuZHLDqSBE
cmFzemlrICg0KToKICAgICAgcGh5OiBwaHktZ29vZ2xlLXVzYjogZml4IFVBRiBvbiBtb2R1bGUg
dW5sb2FkCiAgICAgIHBoeTogcGh5LWdvb2dsZS11c2I6IGZpeCBVQUYgb24gcHJvYmUgZmFpbHVy
ZQogICAgICBwaHk6IHBoeS1nb29nbGUtdXNiOiBmaXggcnVudGltZSBQTSBlbmFibGUgb3JkZXIK
ICAgICAgcGh5OiBwaHktZ29vZ2xlLXVzYjogZml4IHByZW1hdHVyZSBydW50aW1lIHN1c3BlbmQK
CiBkcml2ZXJzL3BoeS9waHktZ29vZ2xlLXVzYi5jIHwgNzggKysrKysrKysrKysrKysrKysrKysr
KysrKysrKystLS0tLS0tLS0tLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCA1MSBpbnNlcnRpb25zKCsp
LCAyNyBkZWxldGlvbnMoLSkKLS0tCmJhc2UtY29tbWl0OiA0ZWM2YmM4MGNjZTE1MzRmZTAyYWQx
MGYwMzFhNDc5NTJiN2FmZmE3CmNoYW5nZS1pZDogMjAyNjEyMjItbGdhLXVzYnBoeS1ycG0tNzky
NWRlOTI4MGE3CgpCZXN0IHJlZ2FyZHMsCi0tICAKQW5kcsOpIERyYXN6aWsgPGFuZHJlLmRyYXN6
aWtAbGluYXJvLm9yZz4KCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlz
dHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0
aW5mby9saW51eC1waHkK
