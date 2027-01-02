Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FCE1606A688
	for <linux-phy@archiver.kernel.org>; Sat,  2 Jan 2027 09:53:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z2ai2YHh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lhE6BEiS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kakpzpSy/lJjWeYzVtpZ/SBrvyeKTeZI5WQBxzsJIw0=; b=Z2ai2YHhxmz2+M1AiRToha8yg8
	gLE/zL/6VRkyp5rrcS/Bu0BTr0TsBIbGF9uDL/TFiBmwDRNkSnQjH4yG9sdJxzgLOwqRfiFPlpZEv
	ho0aKjOulz398TewE312rwVAmpUdID8eSOG+V7Fb4YmbZv/y9QhNg69h0q35g0vzfLmodZqVELqPN
	A04nSypHR7uT8vMcUdUbvh3/Soh5sJUwQyfIRte3RMv3W0PV5dx8ryQdf3EvbeeIeQmXjWDXyN+YD
	PjGeu6esd1YxGFqqvzHN/MNNr7jLkTkA/7eIuy6dALNfXdpyDJcl42pwbyp63zZ3fsafp5Hos7WjY
	6Wc1JAUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvnv-00000002Iml-13cQ;
	Sat, 02 Jan 2027 09:53:39 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjvns-00000002Ij5-09Zg
	for linux-phy@lists.infradead.org;
	Sat, 02 Jan 2027 09:53:38 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so66185765e9.2
        for <linux-phy@lists.infradead.org>; Sat, 02 Jan 2027 01:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798883614; x=1799488414; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lHtz1yabXGM7Lzl/zHVRgy+RR1L9MwPElbNlB3tEV3U=;
        b=lhE6BEiSsWVFbw+YRi8RSIgBJgnoQdrj3hoNdJPJT/1VruuYdSP4VPKdIvMxEK509R
         tu1gcaVZ/DBGS44Ag2CGamkwIkqRo0imlql58wx8gTrHJ3Dq29ApjsOesvbJ6V7qQpbg
         8ZYJAa9P7+vGEhc/QqfKNZqqGdvLYOO+TYT/PXdujqMXsoGKwmteNemCKzVFKB2VU2EG
         us6iVqmTxXksVXSCOo1PKZAPPAi6pAKombuU3KHDl0NA51SmvDKD9/i50sw16Owhb38X
         DwDyg9uaAKTWBwO+oKA+iHhWAbdmAJ0QV5sOtN+EK2dYmhrlzaCXOswQFTwcYBIuylzl
         7ENQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798883614; x=1799488414;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lHtz1yabXGM7Lzl/zHVRgy+RR1L9MwPElbNlB3tEV3U=;
        b=aY0cwrNYBEtsJ5/rOYqDm3prgL7VxPUk6nrqGeHlmYXJjApXMQI3ebOgZC0k6jl5sh
         X4oEs/G//ABNjayqLGEC8mdgLbYsXXcZ85Xb8xUSmuidSD1ZL0/Y2icFF9y40t7WMaj9
         UofVy/yRFtVIQH+XJ1xpCHO5wk9iFMdFaPWvFAYNjhT8JsyR9Mo/sRz2NHvZpZl2eKLf
         +KfFRg9+dunY+lm9vXotKZDRVLoj8WrGnnynn0G4L7GMy2sc2mB2A3wVpWUfsGRtlT19
         py8U5WfZl9VjN6pvBgrKBY/sR3XCGg/0KBznB5FBhCS16GvaYPAJdWHvu9jhv5exi11e
         Xv2Q==
X-Forwarded-Encrypted: i=1; AL+hErGxamYT0ZkfMsff9T8iVsgjvrGzGw912eyn6VT1lvG6g8M/+LyEDuIZ1+Ah5iLWLYxJn1YilrEwy+M=@lists.infradead.org
X-Gm-Message-State: AB4q+uEiN8VEbIJxWwJt2miVSasLK5TQzzCTj5Iyvn+xIIKi5L8JSoVe
	/EoFXJcIN5Te1DqgXKZHCMcKWi2IMTwbgv0YW0M6fXR1g0R85OkEyyR4
X-Gm-Gg: AZFdTZd5GQTahdRzAe/Ox6sg/2/58TDWoDD90CPk1EAAhiqAGMeOUwoZkHA4FNO/Qxu
	fmT6iBG6+biVGcqcSJ0U7PrWlQL6x+jDF1tfBx5X6ZQIomUHursKxlwbTohHQsgvTRnoBmi9uMR
	/IKatEq2rnddUmNA8g3iz5Jkat8KF621mPN38BZICGF5vu5Im68krd0zDgm560DT93RS3i4mm1m
	rIQN42PLMEDoy6JysKgA4PJHobfwDlksgSjkSu8A0isUfDRotgW7XbFTGaxBLkhyzLNiQ4haSu5
	imTwvXru2LJq2Do6Udm2LaA8YQtG/SKd8wXP4KOpyL7KlwUsamPDHgL7M3UnGl0LQfX00cQTLRb
	bJ0ABWRdrHX/eo+tCOUBSMz/dbhrdjMgrGlBR1xapcBqT8cpXaf3PkbhgfJROEvHmE3O3m4LTwj
	7ppw1jeMPw7tqbJY3RcePw//hz2Yrdjj4x36f08n5wnMBjY8h22+kwPWd722ft3hGGD3G3/4mt7
	F/9fOhwtiDo4veBr7SCdwHLm3x3ONV/M7upRZ13Q1AkX7HVSqzQt+4UXBaY6fS+KubYfrX74DZQ
	rwymZH/ekSEKw3uPQclvo+tzAZT4OZe5axszrX0PqqCsfzVjUx1ObbtsKKBu65rccKOsoOBvbsa
	/I61bSw==
X-Received: by 2002:a05:600c:34d3:b0:4bd:96c1:5643 with SMTP id 5b1f17b1804b1-4bdcf8b9583mr510822865e9.29.1798883614134;
        Sat, 02 Jan 2027 01:53:34 -0800 (PST)
Received: from [192.168.0.2] ([197.250.82.197])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm84163133f8f.58.2027.01.02.01.53.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:53:32 -0800 (PST)
From: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>
Date: Sat, 02 Jan 2027 12:51:30 +0300
Subject: [PATCH v3 4/6] dt-bindings: usb: dwc2: Add ZTE zx297520v3 usb
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20270102-zx29usb-v3-4-2faf7ef5fd8f@gmail.com>
References: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
In-Reply-To: <20270102-zx29usb-v3-0-2faf7ef5fd8f@gmail.com>
To: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>, 
 Navid Ghahremani <ghahramani.navid@gmail.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev, linux-pm@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-usb@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=955;
 i=stefandoesinger@gmail.com; h=from:subject:message-id;
 bh=ptM41UVbKo881XxUHfD+HDMny3+TyrzzHp7I+G6xmeU=;
 b=owEBiQJ2/ZANAwAIAT0TvMhUTxoiAcsmYgBrOMi1Xkut5c+HKUogSq4GOLRi06dystG/zGffC
 6BcrC+2aOuJAk8EAAEIADkWIQRDFvS2qgVbJ5UyXWw9E7zIVE8aIgUCazjItRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQPRO8yFRPGiJHJBAAgiAus3YqaHI6rDldMj68etjiBnOA1M7
 N9Jby7xiugVJSfcaheKYJuaseKVe1YRkN8fHccOcVethcbyGi4bWdkxSAbxKRYEKxmwA440cL0z
 f197gDgL74V8iLMgtME92LCszDR2zClbrZjyLmgXSu7wxdbEk+pYuUj72NmVoepzyJ26TLZeb7N
 sd57HGJXGnEaY6wCgTxl0hzH47B+d2FXjJTeYP7r/E6Y9da/fgoJEj6VNuUb5GZJyFqn3hqQxKT
 +XZz0nFbS/YImkBfoF5xVSnNk28583NYZz1jUcTQiq2qyNU84lFxwNEWyzKPwBXERx8Fh2dX+xz
 bCX9/KDKCAZ3+xgRx8BEZTrrYJPTPYIKNTpaw4v4NSNPz8cue+Gyy9mix/kJrX3VFuaHV+Nk+/0
 zC/xGCCuORBFArZB6vpKcHMJ02STa4Xl8oZQY9DaXYrl2Z/WSJfHuwrkOjexlkpszoeQf/L/1uv
 PPF1prNjoflGYtn6KsFy/ml0ml2dXA1OmffMsb29Vx4uTCz3QNPZ/mnPWbVkqg0F4GGMYv0QkjD
 xjxfLPhq81o5w5/gcN7huBiPtupXgDntYM8UqLVII3lmTtTUwI2nqcTYbuvVm95SeYmeFzNRPKc
 pqBBmRvi5ociEG/myHw4IMk71SsBCFYUgGMhhu/Cn6d2iGl5/yn4=
X-Developer-Key: i=stefandoesinger@gmail.com; a=openpgp;
 fpr=4F9C2C8728019633893EBBB98CB81F9A72BBA155
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270102_015337_083570_99D4F908 
X-CRM114-Status: UNSURE (   8.69  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 1.2 (+)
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIHp4Mjk3NTIwdjMgU29DIHVzZXMgYSBEV0MyIFVTQiBjb250cm9sbGVyLiBObyBwYXJ0aWN1
bGFyIHF1aXJrcyBhcmUKa25vd24gYXQgdGhpcyBwb2ludCwgc28gdGhlIGZhbGxiYWNrIHdpbGwg
bWF0Y2ggdG8gdGhlIGR3YzIgZHJpdmVyLiBUaGlzCnNwZWNpZmljIC5jb21wYXRpYmxlIGlzIGFk
ZGVkIGluIGxpbmUgd2l0aCB0aGUgd3JpdGluZy1iaW5kaW5ncwpndWlkZWxpbmVzIGZvciBwb3Nz
aWJsZSBmdXR1cmUgcXVpcmtzLgoKU2lnbmVkLW9mZi1ieTogU3RlZmFuIETDtnNpbmdlciA8c3Rl
ZmFuZG9lc2luZ2VyQGdtYWlsLmNvbT4KLS0tCiBEb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmlu
ZGluZ3MvdXNiL2R3YzIueWFtbCB8IDMgKysrCiAxIGZpbGUgY2hhbmdlZCwgMyBpbnNlcnRpb25z
KCspCgpkaWZmIC0tZ2l0IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3VzYi9k
d2MyLnlhbWwgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvdXNiL2R3YzIueWFt
bAppbmRleCAzYjQ3NjNmNDc2ZWEuLjc0Y2E1M2JkY2Y0YiAxMDA2NDQKLS0tIGEvRG9jdW1lbnRh
dGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3VzYi9kd2MyLnlhbWwKKysrIGIvRG9jdW1lbnRhdGlv
bi9kZXZpY2V0cmVlL2JpbmRpbmdzL3VzYi9kd2MyLnlhbWwKQEAgLTcwLDYgKzcwLDkgQEAgcHJv
cGVydGllczoKICAgICAgICAgICAtIGNvbnN0OiBzbnBzLGR3YzIKICAgICAgIC0gY29uc3Q6IHNh
bXN1bmcsczNjNjQwMC1oc290ZwogICAgICAgLSBjb25zdDogaW50ZWwsc29jZnBnYS1hZ2lsZXgt
aHNvdGcKKyAgICAgIC0gaXRlbXM6CisgICAgICAgICAgLSBjb25zdDogenRlLHp4Mjk3NTIwdjMt
dXNiCisgICAgICAgICAgLSBjb25zdDogc25wcyxkd2MyCiAKICAgcmVnOgogICAgIG1heEl0ZW1z
OiAxCgotLSAKMi41Ni4xCgoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxp
c3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlz
dGluZm8vbGludXgtcGh5Cg==
